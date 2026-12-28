package linuxsim

import (
	"crypto/md5"
	"crypto/sha256"
	"encoding/base64"
	"encoding/hex"
	"fmt"
	"os"
	"path"
	"path/filepath"
	"regexp"
	"sort"
	"strconv"
	"strings"
)

func (sb *Sandbox) cmdPWD(c *cmdCtx, _ []string) {
	fmt.Fprintln(c.stdout, c.session.Cwd)
}

func (sb *Sandbox) cmdCD(c *cmdCtx, args []string) {
	target := c.session.Env["HOME"]
	if len(args) > 0 {
		target = args[0]
		if target == "-" {
			if prev := c.session.Env["OLDPWD"]; prev != "" {
				target = prev
			}
		}
	}
	vp := c.session.resolveVPath(target)
	if !sb.existsLocked(vp) {
		fmt.Fprintf(c.stderr, "bash: cd: %s: No such file or directory\n", target)
		c.exit = 1
		return
	}
	if !sb.isDirLocked(vp) {
		fmt.Fprintf(c.stderr, "bash: cd: %s: Not a directory\n", target)
		c.exit = 1
		return
	}
	c.session.Env["OLDPWD"] = c.session.Cwd
	c.session.Cwd = vp
	c.session.Env["PWD"] = vp
}

func (sb *Sandbox) cmdLS(c *cmdCtx, args []string) {
	long, all, human, dirOnly, showInode := false, false, false, false, false
	var targets []string
	for _, a := range args {
		if strings.HasPrefix(a, "-") && len(a) > 1 {
			for _, ch := range a[1:] {
				switch ch {
				case 'l':
					long = true
				case 'a', 'A':
					all = true
				case 'h':
					human = true
				case 'd':
					dirOnly = true
				case 'i':
					showInode = true
				}
			}
		} else {
			targets = append(targets, a)
		}
	}
	if len(targets) == 0 {
		targets = []string{"."}
	}
	for ti, t := range targets {
		vp := c.session.resolveVPath(t)
		if !sb.existsLocked(vp) {
			fmt.Fprintf(c.stderr, "ls: cannot access '%s': No such file or directory\n", t)
			c.exit = 2
			continue
		}
		if len(targets) > 1 {
			if ti > 0 {
				fmt.Fprintln(c.stdout)
			}
			fmt.Fprintf(c.stdout, "%s:\n", t)
		}
		isLink := false
		if m, ok := sb.state.Meta[vp]; ok && m.Symlink != "" {
			isLink = true
		}
		if dirOnly || !sb.isDirLocked(vp) || (long && isLink) {
			sb.printLSEntry(c, vp, t, long, human, showInode)
			continue
		}
		names, err := sb.listDirLocked(vp)
		if err != nil {
			fmt.Fprintf(c.stderr, "ls: %s\n", err)
			c.exit = 2
			continue
		}
		var out []string
		if all {
			out = append(out, ".", "..")
		}
		for _, n := range names {
			if !all && strings.HasPrefix(n, ".") {
				continue
			}
			out = append(out, n)
		}
		if long {
			fmt.Fprintf(c.stdout, "total %d\n", len(out)*4)
			for _, n := range out {
				child := path.Join(vp, n)
				if n == "." {
					child = vp
				} else if n == ".." {
					child = path.Dir(vp)
				}
				sb.printLSEntry(c, child, n, true, human, showInode)
			}
		} else {
			fmt.Fprintln(c.stdout, strings.Join(out, "  "))
		}
	}
}

func (sb *Sandbox) printLSEntry(c *cmdCtx, vp, display string, long, human, showInode bool) {
	m := sb.state.Meta[vp]
	if m == nil {
		isDir := sb.isDirLocked(vp)
		mode := uint32(0o644)
		if isDir {
			mode = 0o755
		}
		m = &FileMeta{UID: 0, GID: 0, Mode: mode, IsDir: isDir}
	}
	isLink := m.Symlink != ""
	var size int64
	if !isLink {
		if st, err := os.Stat(sb.hostPath(vp)); err == nil {
			size = st.Size()
		}
	} else {
		size = int64(len(m.Symlink))
	}
	prefix := ""
	if showInode {
		prefix = fmt.Sprintf("%d ", 100000+(len(vp)*31)%90000)
	}
	if !long {
		fmt.Fprintf(c.stdout, "%s%s\n", prefix, display)
		return
	}
	modeStr := formatMode(m.Mode, m.IsDir, isLink)
	if len(m.ACLs) > 0 {
		modeStr += "+"
	}
	sz := fmt.Sprintf("%6d", size)
	if human {
		sz = fmt.Sprintf("%6s", fmtBytes(size))
	}
	linkTail := ""
	if isLink {
		linkTail = " -> " + m.Symlink
	}
	fmt.Fprintf(c.stdout, "%s%s 1 %-8s %-8s %s Dec 28 14:20 %s%s\n",
		prefix, modeStr, sb.uidToNameLocked(m.UID), sb.gidToNameLocked(m.GID), sz, display, linkTail)
}

func fmtBytes(b int64) string {
	switch {
	case b >= 1<<30:
		return fmt.Sprintf("%.1fG", float64(b)/(1<<30))
	case b >= 1<<20:
		return fmt.Sprintf("%.1fM", float64(b)/(1<<20))
	case b >= 1<<10:
		return fmt.Sprintf("%.1fK", float64(b)/(1<<10))
	default:
		return fmt.Sprintf("%dB", b)
	}
}

func (sb *Sandbox) cmdMkdir(c *cmdCtx, args []string) {
	mode := uint32(0o777 &^ c.session.Umask)
	var targets []string
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-p", "--parents":
		case "-m", "--mode":
			if i+1 < len(args) {
				if parsed, err := strconv.ParseUint(args[i+1], 8, 32); err == nil {
					mode = uint32(parsed)
				}
				i++
			}
		default:
			if !strings.HasPrefix(args[i], "-") {
				targets = append(targets, args[i])
			}
		}
	}
	uid, gid := 0, 0
	if u, ok := sb.state.Users[c.session.User]; ok {
		uid, gid = u.UID, u.GID
	}
	for _, t := range targets {
		vp := c.session.resolveVPath(t)
		if err := sb.mkdirAllLocked(vp, uid, gid, mode); err != nil {
			fmt.Fprintf(c.stderr, "mkdir: %s\n", err)
			c.exit = 1
		}
	}
}

func (sb *Sandbox) cmdTouch(c *cmdCtx, args []string) {
	for _, a := range args {
		if strings.HasPrefix(a, "-") {
			continue
		}
		vp := c.session.resolveVPath(a)
		if !sb.existsLocked(vp) {
			if err := sb.writeFileUserLocked(c.session, vp, "", false); err != nil {
				fmt.Fprintf(c.stderr, "touch: %s\n", err)
				c.exit = 1
			}
		}
	}
}

func (sb *Sandbox) cmdEcho(c *cmdCtx, args []string) {
	noNL := false
	interp := false
	i := 0
	for i < len(args) {
		if args[i] == "-n" {
			noNL = true
			i++
		} else if args[i] == "-e" {
			interp = true
			i++
		} else if args[i] == "-ne" || args[i] == "-en" {
			noNL, interp = true, true
			i++
		} else {
			break
		}
	}
	s := strings.Join(args[i:], " ")
	if interp {
		s = strings.NewReplacer(`\n`, "\n", `\t`, "\t", `\\`, `\`).Replace(s)
	}
	if noNL {
		fmt.Fprint(c.stdout, s)
	} else {
		fmt.Fprintln(c.stdout, s)
	}
}

func (sb *Sandbox) cmdPrintf(c *cmdCtx, args []string) {
	if len(args) == 0 {
		return
	}
	fmtStr := strings.NewReplacer(`\n`, "\n", `\t`, "\t").Replace(args[0])
	var vals []any
	for _, a := range args[1:] {
		vals = append(vals, a)
	}
	fmt.Fprintf(c.stdout, fmtStr, vals...)
}

func (sb *Sandbox) cmdCat(c *cmdCtx, args []string) {
	num := false
	var files []string
	for _, a := range args {
		if a == "-n" {
			num = true
		} else if !strings.HasPrefix(a, "-") || a == "-" {
			files = append(files, a)
		}
	}
	printText := func(t string) {
		if !num {
			c.stdout.WriteString(t)
			return
		}
		lines := strings.Split(strings.TrimSuffix(t, "\n"), "\n")
		for i, ln := range lines {
			fmt.Fprintf(c.stdout, "%6d\t%s\n", i+1, ln)
		}
	}
	if len(files) == 0 {
		printText(c.stdin)
		return
	}
	for _, f := range files {
		if f == "-" {
			printText(c.stdin)
			continue
		}
		vp := c.session.resolveVPath(f)
		if !sb.canReadFileLocked(c.session, vp) {
			fmt.Fprintf(c.stderr, "cat: %s: Permission denied\n", f)
			c.exit = 1
			continue
		}
		data, err := sb.readFileLocked(vp)
		if err != nil {
			fmt.Fprintf(c.stderr, "cat: %s\n", err)
			c.exit = 1
			continue
		}
		printText(data)
	}
}

func (sb *Sandbox) cmdHeadTail(c *cmdCtx, args []string, isTail bool) {
	n := 10
	var files []string
	for i := 0; i < len(args); i++ {
		if args[i] == "-n" && i+1 < len(args) {
			if v, err := strconv.Atoi(strings.TrimPrefix(args[i+1], "+")); err == nil {
				n = v
			}
			i++
		} else if strings.HasPrefix(args[i], "-n") && len(args[i]) > 2 {
			if v, err := strconv.Atoi(args[i][2:]); err == nil {
				n = v
			}
		} else if strings.HasPrefix(args[i], "-") && len(args[i]) > 1 {
			if v, err := strconv.Atoi(args[i][1:]); err == nil {
				n = v
			}
		} else {
			files = append(files, args[i])
		}
	}
	emit := func(text string) {
		trimmed := strings.TrimSuffix(text, "\n")
		if trimmed == "" {
			return
		}
		lines := strings.Split(trimmed, "\n")
		if isTail {
			if n < len(lines) {
				lines = lines[len(lines)-n:]
			}
		} else {
			if n < len(lines) {
				lines = lines[:n]
			}
		}
		fmt.Fprintln(c.stdout, strings.Join(lines, "\n"))
	}
	if len(files) == 0 {
		emit(c.stdin)
		return
	}
	for _, f := range files {
		data, err := sb.readFileLocked(c.session.resolveVPath(f))
		if err != nil {
			fmt.Fprintf(c.stderr, "%s\n", err)
			c.exit = 1
			continue
		}
		emit(data)
	}
}

func (sb *Sandbox) cmdTee(c *cmdCtx, args []string) {
	appendMode := false
	var files []string
	for _, a := range args {
		if a == "-a" {
			appendMode = true
		} else if !strings.HasPrefix(a, "-") {
			files = append(files, a)
		}
	}
	c.stdout.WriteString(c.stdin)
	for _, f := range files {
		if err := sb.writeFileUserLocked(c.session, c.session.resolveVPath(f), c.stdin, appendMode); err != nil {
			fmt.Fprintf(c.stderr, "tee: %s\n", err)
			c.exit = 1
		}
	}
}

func (sb *Sandbox) cmdCP(c *cmdCtx, args []string) {
	rec := false
	var paths []string
	for _, a := range args {
		if strings.HasPrefix(a, "-") {
			if strings.ContainsAny(a, "rRa") {
				rec = true
			}
		} else {
			paths = append(paths, a)
		}
	}
	if len(paths) < 2 {
		fmt.Fprintln(c.stderr, "cp: missing file operand")
		c.exit = 1
		return
	}
	dst := c.session.resolveVPath(paths[len(paths)-1])
	dstIsDir := sb.existsLocked(dst) && sb.isDirLocked(dst)
	for _, srcArg := range paths[:len(paths)-1] {
		src := c.session.resolveVPath(srcArg)
		if !sb.existsLocked(src) {
			fmt.Fprintf(c.stderr, "cp: cannot stat '%s': No such file or directory\n", srcArg)
			c.exit = 1
			continue
		}
		target := dst
		if dstIsDir {
			target = path.Join(dst, path.Base(src))
		}
		if sb.isDirLocked(src) {
			if !rec {
				fmt.Fprintf(c.stderr, "cp: -r not specified; omitting directory '%s'\n", srcArg)
				c.exit = 1
				continue
			}
			for _, f := range sb.walkFilesLocked(src) {
				rel := strings.TrimPrefix(f, src)
				destItem := path.Join(target, rel)
				if sb.isDirLocked(f) {
					m := sb.ensureMetaLocked(f, true)
					_ = sb.mkdirAllLocked(destItem, m.UID, m.GID, m.Mode)
				} else if data, err := sb.readFileLocked(f); err == nil {
					m := sb.ensureMetaLocked(f, false)
					_ = sb.writeFileRawLocked(destItem, data, m.UID, m.GID, m.Mode)
				}
			}
		} else {
			data, err := sb.readFileLocked(src)
			if err != nil {
				fmt.Fprintf(c.stderr, "cp: %s\n", err)
				c.exit = 1
				continue
			}
			m := sb.ensureMetaLocked(src, false)
			_ = sb.writeFileRawLocked(target, data, m.UID, m.GID, m.Mode)
		}
	}
}

func (sb *Sandbox) cmdMV(c *cmdCtx, args []string) {
	var paths []string
	for _, a := range args {
		if !strings.HasPrefix(a, "-") {
			paths = append(paths, a)
		}
	}
	if len(paths) < 2 {
		fmt.Fprintln(c.stderr, "mv: missing file operand")
		c.exit = 1
		return
	}
	dst := c.session.resolveVPath(paths[len(paths)-1])
	dstIsDir := sb.existsLocked(dst) && sb.isDirLocked(dst)
	for _, srcArg := range paths[:len(paths)-1] {
		src := c.session.resolveVPath(srcArg)
		target := dst
		if dstIsDir {
			target = path.Join(dst, path.Base(src))
		}
		if err := os.Rename(sb.hostPath(src), sb.hostPath(target)); err != nil {
			fmt.Fprintf(c.stderr, "mv: cannot stat '%s': No such file or directory\n", srcArg)
			c.exit = 1
			continue
		}
		if m, ok := sb.state.Meta[src]; ok {
			sb.state.Meta[target] = m
			delete(sb.state.Meta, src)
		}
	}
}

func (sb *Sandbox) cmdRM(c *cmdCtx, args []string) {
	rec, force := false, false
	var targets []string
	for _, a := range args {
		if strings.HasPrefix(a, "-") && len(a) > 1 {
			if strings.ContainsAny(a, "rR") {
				rec = true
			}
			if strings.Contains(a, "f") {
				force = true
			}
		} else {
			targets = append(targets, a)
		}
	}
	for _, t := range targets {
		vp := c.session.resolveVPath(t)
		if err := sb.removeLocked(vp, rec); err != nil && !force {
			fmt.Fprintf(c.stderr, "rm: %s\n", err)
			c.exit = 1
		}
	}
}

func (sb *Sandbox) cmdLN(c *cmdCtx, args []string) {
	sym, force := false, false
	var paths []string
	for _, a := range args {
		if strings.HasPrefix(a, "-") && len(a) > 1 {
			if strings.Contains(a, "s") {
				sym = true
			}
			if strings.Contains(a, "f") {
				force = true
			}
		} else {
			paths = append(paths, a)
		}
	}
	if len(paths) < 2 {
		fmt.Fprintln(c.stderr, "ln: missing file operand")
		c.exit = 1
		return
	}
	target := paths[0]
	linkPath := c.session.resolveVPath(paths[1])
	if sb.existsLocked(linkPath) && sb.isDirLocked(linkPath) {
		linkPath = path.Join(linkPath, path.Base(target))
	}
	if force {
		delete(sb.state.Meta, linkPath)
	}
	if sym {
		_ = sb.mkdirAllLocked(path.Dir(linkPath), 0, 0, 0o755)
		sb.state.Meta[linkPath] = &FileMeta{UID: 0, GID: 0, Mode: 0o777, Symlink: target}
	} else {
		data, err := sb.readFileLocked(c.session.resolveVPath(target))
		if err != nil {
			fmt.Fprintf(c.stderr, "ln: %s\n", err)
			c.exit = 1
			return
		}
		_ = sb.writeFileRawLocked(linkPath, data, 0, 0, 0o644)
	}
}

func (sb *Sandbox) cmdReadlink(c *cmdCtx, args []string) {
	follow := false
	target := ""
	for _, a := range args {
		if a == "-f" {
			follow = true
		} else if !strings.HasPrefix(a, "-") {
			target = a
		}
	}
	vp := c.session.resolveVPath(target)
	if follow {
		fmt.Fprintln(c.stdout, sb.resolveFollowLocked(vp))
		return
	}
	if m, ok := sb.state.Meta[vp]; ok && m.Symlink != "" {
		fmt.Fprintln(c.stdout, m.Symlink)
		return
	}
	c.exit = 1
}

func (sb *Sandbox) cmdChmod(c *cmdCtx, args []string) {
	rec := false
	var rest []string
	for _, a := range args {
		if a == "-R" || a == "--recursive" {
			rec = true
		} else {
			rest = append(rest, a)
		}
	}
	if len(rest) < 2 {
		fmt.Fprintln(c.stderr, "chmod: missing operand")
		c.exit = 1
		return
	}
	spec := rest[0]
	for _, t := range rest[1:] {
		vp := c.session.resolveVPath(t)
		if !sb.existsLocked(vp) {
			fmt.Fprintf(c.stderr, "chmod: cannot access '%s': No such file or directory\n", t)
			c.exit = 1
			continue
		}
		targets := []string{vp}
		if rec && sb.isDirLocked(vp) {
			targets = sb.walkFilesLocked(vp)
		}
		for _, item := range targets {
			m := sb.ensureMetaLocked(item, sb.isDirLocked(item))
			newMode, ok := applyMode(m.Mode, spec)
			if !ok {
				fmt.Fprintf(c.stderr, "chmod: invalid mode: '%s'\n", spec)
				c.exit = 1
				return
			}
			m.Mode = newMode
		}
	}
}

func applyMode(cur uint32, spec string) (uint32, bool) {
	if parsed, err := strconv.ParseUint(spec, 8, 32); err == nil {
		return uint32(parsed), true
	}
	mode := cur
	for _, part := range strings.Split(spec, ",") {
		idx := strings.IndexAny(part, "+-=")
		if idx < 0 {
			return cur, false
		}
		who := part[:idx]
		op := part[idx]
		perms := part[idx+1:]
		if who == "" {
			who = "a"
		}
		var bits uint32
		for _, p := range perms {
			switch p {
			case 'r':
				if strings.ContainsAny(who, "ua") {
					bits |= 0o400
				}
				if strings.ContainsAny(who, "ga") {
					bits |= 0o040
				}
				if strings.ContainsAny(who, "oa") {
					bits |= 0o004
				}
			case 'w':
				if strings.ContainsAny(who, "ua") {
					bits |= 0o200
				}
				if strings.ContainsAny(who, "ga") {
					bits |= 0o020
				}
				if strings.ContainsAny(who, "oa") {
					bits |= 0o002
				}
			case 'x':
				if strings.ContainsAny(who, "ua") {
					bits |= 0o100
				}
				if strings.ContainsAny(who, "ga") {
					bits |= 0o010
				}
				if strings.ContainsAny(who, "oa") {
					bits |= 0o001
				}
			case 's':
				if strings.ContainsAny(who, "ua") {
					bits |= 0o4000
				}
				if strings.ContainsAny(who, "ga") {
					bits |= 0o2000
				}
			case 't':
				bits |= 0o1000
			}
		}
		switch op {
		case '+':
			mode |= bits
		case '-':
			mode &^= bits
		case '=':
			if strings.ContainsAny(who, "ua") {
				mode &^= 0o700
			}
			if strings.ContainsAny(who, "ga") {
				mode &^= 0o070
			}
			if strings.ContainsAny(who, "oa") {
				mode &^= 0o007
			}
			mode |= bits
		}
	}
	return mode, true
}

func (sb *Sandbox) cmdChown(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "chown") {
		return
	}
	rec := false
	var rest []string
	for _, a := range args {
		if a == "-R" || a == "--recursive" {
			rec = true
		} else if !strings.HasPrefix(a, "-") {
			rest = append(rest, a)
		}
	}
	if len(rest) < 2 {
		fmt.Fprintln(c.stderr, "chown: missing operand")
		c.exit = 1
		return
	}
	ownerSpec := rest[0]
	parts := strings.SplitN(ownerSpec, ":", 2)
	uName := parts[0]
	gName := ""
	if len(parts) == 2 {
		gName = parts[1]
	}
	uid, gid := -1, -1
	if uName != "" {
		if u, ok := sb.state.Users[uName]; ok {
			uid = u.UID
		} else {
			fmt.Fprintf(c.stderr, "chown: invalid user: '%s'\n", ownerSpec)
			c.exit = 1
			return
		}
	}
	if gName != "" {
		if g, ok := sb.state.Groups[gName]; ok {
			gid = g.GID
		} else {
			fmt.Fprintf(c.stderr, "chown: invalid group: '%s'\n", ownerSpec)
			c.exit = 1
			return
		}
	}
	for _, t := range rest[1:] {
		vp := c.session.resolveVPath(t)
		targets := []string{vp}
		if rec && sb.isDirLocked(vp) {
			targets = sb.walkFilesLocked(vp)
		}
		for _, item := range targets {
			m := sb.ensureMetaLocked(item, sb.isDirLocked(item))
			if uid >= 0 {
				m.UID = uid
			}
			if gid >= 0 {
				m.GID = gid
			}
		}
	}
}

func (sb *Sandbox) cmdChgrp(c *cmdCtx, args []string) {
	if len(args) < 2 {
		fmt.Fprintln(c.stderr, "chgrp: missing operand")
		c.exit = 1
		return
	}
	sb.cmdChown(c, append([]string{":" + args[0]}, args[1:]...))
}

func (sb *Sandbox) cmdUmask(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintf(c.stdout, "%04o\n", c.session.Umask)
		return
	}
	if v, err := strconv.ParseUint(args[0], 8, 32); err == nil {
		c.session.Umask = uint32(v)
	}
}

func (sb *Sandbox) cmdSetfacl(c *cmdCtx, args []string) {
	modify, remove, removeAll, rec := "", "", false, false
	var targets []string
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-m":
			if i+1 < len(args) {
				modify = args[i+1]
				i++
			}
		case "-x":
			if i+1 < len(args) {
				remove = args[i+1]
				i++
			}
		case "-b":
			removeAll = true
		case "-R":
			rec = true
		case "-d":
		default:
			if !strings.HasPrefix(args[i], "-") {
				targets = append(targets, args[i])
			}
		}
	}
	for _, t := range targets {
		vp := c.session.resolveVPath(t)
		items := []string{vp}
		if rec && sb.isDirLocked(vp) {
			items = sb.walkFilesLocked(vp)
		}
		for _, item := range items {
			m := sb.ensureMetaLocked(item, sb.isDirLocked(item))
			if m.ACLs == nil {
				m.ACLs = map[string]string{}
			}
			if removeAll {
				m.ACLs = map[string]string{}
			}
			if remove != "" {
				delete(m.ACLs, remove)
			}
			if modify != "" {
				parts := strings.Split(modify, ":")
				if len(parts) >= 3 {
					key := parts[0] + ":" + parts[1]
					m.ACLs[key] = parts[2]
				}
			}
		}
	}
}

func (sb *Sandbox) cmdGetfacl(c *cmdCtx, args []string) {
	for _, t := range args {
		if strings.HasPrefix(t, "-") {
			continue
		}
		vp := c.session.resolveVPath(t)
		m := sb.ensureMetaLocked(vp, sb.isDirLocked(vp))
		fmt.Fprintf(c.stdout, "# file: %s\n# owner: %s\n# group: %s\nuser::%s\n",
			t, sb.uidToNameLocked(m.UID), sb.gidToNameLocked(m.GID), permTriplet(m.Mode>>6))
		var keys []string
		for k := range m.ACLs {
			keys = append(keys, k)
		}
		sort.Strings(keys)
		for _, k := range keys {
			fmt.Fprintf(c.stdout, "%s:%s\n", k, m.ACLs[k])
		}
		fmt.Fprintf(c.stdout, "group::%s\nother::%s\n\n", permTriplet(m.Mode>>3), permTriplet(m.Mode))
	}
}

func permTriplet(v uint32) string {
	b := []byte("---")
	if v&4 != 0 {
		b[0] = 'r'
	}
	if v&2 != 0 {
		b[1] = 'w'
	}
	if v&1 != 0 {
		b[2] = 'x'
	}
	return string(b)
}

func (sb *Sandbox) cmdChattr(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "chattr") {
		return
	}
	if len(args) < 2 {
		return
	}
	spec := args[0]
	for _, t := range args[1:] {
		vp := c.session.resolveVPath(t)
		m := sb.ensureMetaLocked(vp, sb.isDirLocked(vp))
		if strings.HasPrefix(spec, "+") {
			for _, ch := range spec[1:] {
				if !strings.ContainsRune(m.Attrs, ch) {
					m.Attrs += string(ch)
				}
			}
		} else if strings.HasPrefix(spec, "-") {
			for _, ch := range spec[1:] {
				m.Attrs = strings.ReplaceAll(m.Attrs, string(ch), "")
			}
		}
	}
}

func (sb *Sandbox) cmdLsattr(c *cmdCtx, args []string) {
	if len(args) == 0 {
		args = []string{"."}
	}
	for _, t := range args {
		vp := c.session.resolveVPath(t)
		m := sb.ensureMetaLocked(vp, sb.isDirLocked(vp))
		attr := "--------------e-------"
		if strings.Contains(m.Attrs, "i") {
			attr = "----i---------e-------"
		} else if strings.Contains(m.Attrs, "a") {
			attr = "-----a--------e-------"
		}
		fmt.Fprintf(c.stdout, "%s %s\n", attr, t)
	}
}

func (sb *Sandbox) cmdStat(c *cmdCtx, args []string) {
	for _, t := range args {
		if strings.HasPrefix(t, "-") {
			continue
		}
		vp := c.session.resolveVPath(t)
		if !sb.existsLocked(vp) {
			fmt.Fprintf(c.stderr, "stat: cannot statx '%s': No such file or directory\n", t)
			c.exit = 1
			continue
		}
		m := sb.ensureMetaLocked(vp, sb.isDirLocked(vp))
		kind := "regular file"
		if m.IsDir {
			kind = "directory"
		} else if m.Symlink != "" {
			kind = "symbolic link"
		}
		fmt.Fprintf(c.stdout, "  File: %s\nAccess: (%04o/%s)  Uid: (%5d/%8s)   Gid: (%5d/%8s)\n  Type: %s\n",
			t, m.Mode, formatMode(m.Mode, m.IsDir, m.Symlink != ""), m.UID, sb.uidToNameLocked(m.UID), m.GID, sb.gidToNameLocked(m.GID), kind)
	}
}

func (sb *Sandbox) cmdFind(c *cmdCtx, args []string) {
	root := "."
	namePat, typ, permSpec, userSpec := "", "", "", ""
	i := 0
	if len(args) > 0 && !strings.HasPrefix(args[0], "-") {
		root = args[0]
		i = 1
	}
	for i < len(args) {
		switch args[i] {
		case "-name", "-iname":
			if i+1 < len(args) {
				namePat = args[i+1]
				i++
			}
		case "-type":
			if i+1 < len(args) {
				typ = args[i+1]
				i++
			}
		case "-perm":
			if i+1 < len(args) {
				permSpec = args[i+1]
				i++
			}
		case "-user":
			if i+1 < len(args) {
				userSpec = args[i+1]
				i++
			}
		case "-maxdepth":
			i++
		}
		i++
	}
	vpRoot := c.session.resolveVPath(root)
	if !sb.existsLocked(vpRoot) {
		fmt.Fprintf(c.stderr, "find: '%s': No such file or directory\n", root)
		c.exit = 1
		return
	}
	for _, f := range sb.walkFilesLocked(vpRoot) {
		m := sb.ensureMetaLocked(f, sb.isDirLocked(f))
		if namePat != "" {
			if ok, _ := filepath.Match(namePat, path.Base(f)); !ok {
				continue
			}
		}
		if typ == "f" && (m.IsDir || m.Symlink != "") {
			continue
		}
		if typ == "d" && !m.IsDir {
			continue
		}
		if typ == "l" && m.Symlink == "" {
			continue
		}
		if userSpec != "" && sb.uidToNameLocked(m.UID) != userSpec {
			continue
		}
		if permSpec != "" {
			if strings.HasPrefix(permSpec, "-") {
				if p, err := strconv.ParseUint(permSpec[1:], 8, 32); err == nil {
					if m.Mode&uint32(p) != uint32(p) {
						continue
					}
				}
			} else if p, err := strconv.ParseUint(permSpec, 8, 32); err == nil {
				if m.Mode != uint32(p) {
					continue
				}
			}
		}
		fmt.Fprintln(c.stdout, f)
	}
}

func (sb *Sandbox) cmdGrep(c *cmdCtx, args []string) {
	ignoreCase, invert, showNum, countOnly := false, false, false, false
	pattern := ""
	var files []string
	for i := 0; i < len(args); i++ {
		a := args[i]
		if strings.HasPrefix(a, "-") && len(a) > 1 && pattern == "" {
			for _, ch := range a[1:] {
				switch ch {
				case 'i':
					ignoreCase = true
				case 'v':
					invert = true
				case 'n':
					showNum = true
				case 'c':
					countOnly = true
				case 'E', 'r', 'R', 'o', 'q', 'l':
				}
			}
			continue
		}
		if pattern == "" {
			pattern = a
		} else {
			files = append(files, a)
		}
	}
	if pattern == "" {
		c.exit = 2
		return
	}
	expr := pattern
	if ignoreCase {
		expr = "(?i)" + expr
	}
	re, err := regexp.Compile(expr)
	if err != nil {
		re = regexp.MustCompile(regexp.QuoteMeta(pattern))
	}
	matched := 0
	scan := func(label, text string) {
		lines := strings.Split(strings.TrimSuffix(text, "\n"), "\n")
		for idx, ln := range lines {
			hit := re.MatchString(ln)
			if invert {
				hit = !hit
			}
			if hit {
				matched++
				if !countOnly {
					prefix := ""
					if len(files) > 1 && label != "" {
						prefix += label + ":"
					}
					if showNum {
						prefix += fmt.Sprintf("%d:", idx+1)
					}
					fmt.Fprintf(c.stdout, "%s%s\n", prefix, ln)
				}
			}
		}
	}
	if len(files) == 0 {
		scan("", c.stdin)
	} else {
		for _, f := range files {
			if data, err := sb.readFileLocked(c.session.resolveVPath(f)); err == nil {
				scan(f, data)
			}
		}
	}
	if countOnly {
		fmt.Fprintln(c.stdout, matched)
	}
	if matched == 0 {
		c.exit = 1
	}
}

func (sb *Sandbox) cmdWC(c *cmdCtx, args []string) {
	linesF, wordsF, bytesF := false, false, false
	var files []string
	for _, a := range args {
		if strings.HasPrefix(a, "-") {
			if strings.Contains(a, "l") {
				linesF = true
			}
			if strings.Contains(a, "w") {
				wordsF = true
			}
			if strings.Contains(a, "c") {
				bytesF = true
			}
		} else {
			files = append(files, a)
		}
	}
	if !linesF && !wordsF && !bytesF {
		linesF, wordsF, bytesF = true, true, true
	}
	show := func(text, label string) {
		nl := strings.Count(text, "\n")
		nw := len(strings.Fields(text))
		nb := len(text)
		var cols []string
		if linesF {
			cols = append(cols, strconv.Itoa(nl))
		}
		if wordsF {
			cols = append(cols, strconv.Itoa(nw))
		}
		if bytesF {
			cols = append(cols, strconv.Itoa(nb))
		}
		if label != "" {
			cols = append(cols, label)
		}
		fmt.Fprintln(c.stdout, strings.Join(cols, " "))
	}
	if len(files) == 0 {
		show(c.stdin, "")
		return
	}
	for _, f := range files {
		data, err := sb.readFileLocked(c.session.resolveVPath(f))
		if err != nil {
			fmt.Fprintf(c.stderr, "wc: %s\n", err)
			c.exit = 1
			continue
		}
		show(data, f)
	}
}

func (sb *Sandbox) cmdSort(c *cmdCtx, args []string) {
	rev, uniq, num := false, false, false
	var files []string
	for _, a := range args {
		if strings.HasPrefix(a, "-") {
			if strings.Contains(a, "r") {
				rev = true
			}
			if strings.Contains(a, "u") {
				uniq = true
			}
			if strings.Contains(a, "n") {
				num = true
			}
		} else {
			files = append(files, a)
		}
	}
	data := c.stdin
	if len(files) > 0 {
		var buf strings.Builder
		for _, f := range files {
			if d, err := sb.readFileLocked(c.session.resolveVPath(f)); err == nil {
				buf.WriteString(d)
			}
		}
		data = buf.String()
	}
	lines := strings.Split(strings.TrimSuffix(data, "\n"), "\n")
	if len(lines) == 1 && lines[0] == "" {
		return
	}
	sort.SliceStable(lines, func(i, j int) bool {
		if num {
			ai, _ := strconv.ParseFloat(strings.Fields(lines[i] + " 0")[0], 64)
			aj, _ := strconv.ParseFloat(strings.Fields(lines[j] + " 0")[0], 64)
			if rev {
				return ai > aj
			}
			return ai < aj
		}
		if rev {
			return lines[i] > lines[j]
		}
		return lines[i] < lines[j]
	})
	if uniq {
		var u []string
		for _, ln := range lines {
			if len(u) == 0 || u[len(u)-1] != ln {
				u = append(u, ln)
			}
		}
		lines = u
	}
	fmt.Fprintln(c.stdout, strings.Join(lines, "\n"))
}

func (sb *Sandbox) cmdUniq(c *cmdCtx, args []string) {
	count := false
	for _, a := range args {
		if a == "-c" {
			count = true
		}
	}
	lines := strings.Split(strings.TrimSuffix(c.stdin, "\n"), "\n")
	if len(lines) == 1 && lines[0] == "" {
		return
	}
	for i := 0; i < len(lines); {
		j := i + 1
		for j < len(lines) && lines[j] == lines[i] {
			j++
		}
		if count {
			fmt.Fprintf(c.stdout, "%7d %s\n", j-i, lines[i])
		} else {
			fmt.Fprintln(c.stdout, lines[i])
		}
		i = j
	}
}

func (sb *Sandbox) cmdCut(c *cmdCtx, args []string) {
	delim := "\t"
	field := 1
	var files []string
	for i := 0; i < len(args); i++ {
		if args[i] == "-d" && i+1 < len(args) {
			delim = args[i+1]
			i++
		} else if strings.HasPrefix(args[i], "-d") && len(args[i]) > 2 {
			delim = args[i][2:]
		} else if args[i] == "-f" && i+1 < len(args) {
			field, _ = strconv.Atoi(strings.Split(args[i+1], ",")[0])
			i++
		} else if strings.HasPrefix(args[i], "-f") && len(args[i]) > 2 {
			field, _ = strconv.Atoi(strings.Split(args[i][2:], ",")[0])
		} else if !strings.HasPrefix(args[i], "-") {
			files = append(files, args[i])
		}
	}
	data := c.stdin
	if len(files) > 0 {
		if d, err := sb.readFileLocked(c.session.resolveVPath(files[0])); err == nil {
			data = d
		}
	}
	for _, ln := range strings.Split(strings.TrimSuffix(data, "\n"), "\n") {
		cols := strings.Split(ln, delim)
		if field >= 1 && field <= len(cols) {
			fmt.Fprintln(c.stdout, cols[field-1])
		}
	}
}

func (sb *Sandbox) cmdAwk(c *cmdCtx, args []string) {
	fs := ""
	prog := ""
	var files []string
	for i := 0; i < len(args); i++ {
		if args[i] == "-F" && i+1 < len(args) {
			fs = args[i+1]
			i++
		} else if strings.HasPrefix(args[i], "-F") {
			fs = args[i][2:]
		} else if prog == "" {
			prog = args[i]
		} else {
			files = append(files, args[i])
		}
	}
	data := c.stdin
	if len(files) > 0 {
		if d, err := sb.readFileLocked(c.session.resolveVPath(files[0])); err == nil {
			data = d
		}
	}
	fieldRe := regexp.MustCompile(`\$([0-9]+)`)
	for _, ln := range strings.Split(strings.TrimSuffix(data, "\n"), "\n") {
		if ln == "" {
			continue
		}
		var cols []string
		if fs == "" {
			cols = strings.Fields(ln)
		} else {
			cols = strings.Split(ln, fs)
		}
		if strings.Contains(prog, "print") {
			m := fieldRe.FindAllStringSubmatch(prog, -1)
			if len(m) == 0 {
				fmt.Fprintln(c.stdout, ln)
				continue
			}
			var out []string
			for _, f := range m {
				idx, _ := strconv.Atoi(f[1])
				if idx == 0 {
					out = append(out, ln)
				} else if idx-1 < len(cols) {
					out = append(out, cols[idx-1])
				}
			}
			fmt.Fprintln(c.stdout, strings.Join(out, " "))
		}
	}
}

func (sb *Sandbox) cmdSed(c *cmdCtx, args []string) {
	inPlace := false
	expr := ""
	var files []string
	for _, a := range args {
		if a == "-i" || strings.HasPrefix(a, "-i") {
			inPlace = true
		} else if a == "-n" || a == "-E" || a == "-r" {
		} else if expr == "" {
			expr = a
		} else {
			files = append(files, a)
		}
	}
	apply := func(text string) string {
		if strings.HasPrefix(expr, "s") && len(expr) >= 4 {
			sep := expr[1:2]
			parts := strings.Split(expr[2:], sep)
			if len(parts) >= 2 {
				oldStr, newStr := parts[0], parts[1]
				global := len(parts) >= 3 && strings.Contains(parts[2], "g")
				re, err := regexp.Compile(oldStr)
				if err != nil {
					if global {
						return strings.ReplaceAll(text, oldStr, newStr)
					}
					return strings.Replace(text, oldStr, newStr, 1)
				}
				if global {
					return re.ReplaceAllLiteralString(text, newStr)
				}
				loc := re.FindStringIndex(text)
				if loc == nil {
					return text
				}
				return text[:loc[0]] + newStr + text[loc[1]:]
			}
		}
		return text
	}
	if len(files) == 0 {
		c.stdout.WriteString(apply(c.stdin))
		return
	}
	for _, f := range files {
		vp := c.session.resolveVPath(f)
		data, err := sb.readFileLocked(vp)
		if err != nil {
			fmt.Fprintf(c.stderr, "sed: %s\n", err)
			c.exit = 1
			continue
		}
		out := apply(data)
		if inPlace {
			_ = sb.writeFileUserLocked(c.session, vp, out, false)
		} else {
			c.stdout.WriteString(out)
		}
	}
}

func (sb *Sandbox) cmdTR(c *cmdCtx, args []string) {
	if len(args) >= 2 {
		out := c.stdin
		if args[0] == "-d" {
			for _, ch := range args[1] {
				out = strings.ReplaceAll(out, string(ch), "")
			}
			c.stdout.WriteString(out)
			return
		}
		for i := 0; i < len(args[0]) && i < len(args[1]); i++ {
			out = strings.ReplaceAll(out, string(args[0][i]), string(args[1][i]))
		}
		c.stdout.WriteString(out)
		return
	}
	c.stdout.WriteString(c.stdin)
}

func (sb *Sandbox) cmdTar(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintln(c.stderr, "tar: must specify one of -c, -x, -t")
		c.exit = 2
		return
	}
	flags := args[0]
	create := strings.Contains(flags, "c")
	extract := strings.Contains(flags, "x")
	list := strings.Contains(flags, "t")
	verbose := strings.Contains(flags, "v")
	archive := ""
	destDir := c.session.Cwd
	var sources []string
	for i := 1; i < len(args); i++ {
		if args[i] == "-C" && i+1 < len(args) {
			destDir = c.session.resolveVPath(args[i+1])
			i++
		} else if args[i] == "-f" && i+1 < len(args) {
			archive = c.session.resolveVPath(args[i+1])
			i++
		} else if archive == "" && strings.Contains(flags, "f") {
			archive = c.session.resolveVPath(args[i])
		} else {
			sources = append(sources, args[i])
		}
	}
	if create && archive != "" {
		var manifest []string
		for _, src := range sources {
			vp := c.session.resolveVPath(src)
			for _, f := range sb.walkFilesLocked(vp) {
				manifest = append(manifest, f)
				if verbose {
					fmt.Fprintln(c.stdout, strings.TrimPrefix(f, "/"))
				}
			}
		}
		payload := "LINUXFORGE_TAR\n" + strings.Join(manifest, "\n") + "\n"
		_ = sb.writeFileUserLocked(c.session, archive, payload, false)
		return
	}
	if list && archive != "" {
		data, err := sb.readFileLocked(archive)
		if err != nil {
			fmt.Fprintf(c.stderr, "tar: %s\n", err)
			c.exit = 2
			return
		}
		for _, ln := range strings.Split(data, "\n") {
			if ln != "" && ln != "LINUXFORGE_TAR" {
				fmt.Fprintln(c.stdout, strings.TrimPrefix(ln, "/"))
			}
		}
		return
	}
	if extract && archive != "" {
		data, err := sb.readFileLocked(archive)
		if err != nil {
			fmt.Fprintf(c.stderr, "tar: %s\n", err)
			c.exit = 2
			return
		}
		for _, ln := range strings.Split(data, "\n") {
			if ln == "" || ln == "LINUXFORGE_TAR" {
				continue
			}
			dst := path.Join(destDir, path.Base(ln))
			if sb.existsLocked(ln) && !sb.isDirLocked(ln) {
				if content, err := sb.readFileLocked(ln); err == nil {
					_ = sb.writeFileRawLocked(dst, content, 0, 0, 0o644)
				}
			}
			if verbose {
				fmt.Fprintln(c.stdout, dst)
			}
		}
	}
}

func (sb *Sandbox) cmdHash(c *cmdCtx, args []string, kind string) {
	sum := func(data []byte) string {
		switch kind {
		case "md5":
			h := md5.Sum(data)
			return hex.EncodeToString(h[:])
		case "sha256":
			h := sha256.Sum256(data)
			return hex.EncodeToString(h[:])
		default:
			return base64.StdEncoding.EncodeToString(data)
		}
	}
	if len(args) == 0 {
		if kind == "base64" {
			fmt.Fprintln(c.stdout, sum([]byte(c.stdin)))
		} else {
			fmt.Fprintf(c.stdout, "%s  -\n", sum([]byte(c.stdin)))
		}
		return
	}
	for _, a := range args {
		if a == "-d" && kind == "base64" {
			raw, err := base64.StdEncoding.DecodeString(strings.TrimSpace(c.stdin))
			if err == nil {
				c.stdout.Write(raw)
			}
			return
		}
		if strings.HasPrefix(a, "-") {
			continue
		}
		if data, err := sb.readFileLocked(c.session.resolveVPath(a)); err == nil {
			if kind == "base64" {
				fmt.Fprintln(c.stdout, sum([]byte(data)))
			} else {
				fmt.Fprintf(c.stdout, "%s  %s\n", sum([]byte(data)), a)
			}
		}
	}
}

func (sb *Sandbox) cmdWhich(c *cmdCtx, args []string) {
	for _, a := range args {
		if _, ok := sb.builtins[a]; ok {
			fmt.Fprintf(c.stdout, "/usr/bin/%s\n", a)
		} else if pkg := pkgForBinary(a); sb.isPkgInstalledLocked(pkg) {
			fmt.Fprintf(c.stdout, "/usr/bin/%s\n", a)
		} else {
			c.exit = 1
		}
	}
}

func (sb *Sandbox) cmdDU(c *cmdCtx, args []string) {
	target := "."
	for _, a := range args {
		if !strings.HasPrefix(a, "-") {
			target = a
		}
	}
	vp := c.session.resolveVPath(target)
	var total int64
	for _, f := range sb.walkFilesLocked(vp) {
		if st, err := os.Stat(sb.hostPath(f)); err == nil && !st.IsDir() {
			total += st.Size()
		}
	}
	if total < 4096 {
		total = 4096
	}
	fmt.Fprintf(c.stdout, "%s\t%s\n", fmtBytes(total), target)
}

func (sb *Sandbox) cmdDF(c *cmdCtx, args []string) {
	showType := false
	for _, a := range args {
		if strings.Contains(a, "T") {
			showType = true
		}
	}
	if showType {
		fmt.Fprintln(c.stdout, "Filesystem     Type   Size  Used Avail Use% Mounted on")
	} else {
		fmt.Fprintln(c.stdout, "Filesystem     Size  Used Avail Use% Mounted on")
	}
	for _, m := range sb.state.Mounts {
		avail := m.SizeGB - m.UsedGB
		if avail < 0 {
			avail = 0
		}
		pct := 0
		if m.SizeGB > 0 {
			pct = m.UsedGB * 100 / m.SizeGB
		}
		if showType {
			fmt.Fprintf(c.stdout, "%-14s %-6s %3dG  %3dG  %3dG %3d%% %s\n", m.Source, m.FSType, m.SizeGB, m.UsedGB, avail, pct, m.Target)
		} else {
			fmt.Fprintf(c.stdout, "%-14s %3dG  %3dG  %3dG %3d%% %s\n", m.Source, m.SizeGB, m.UsedGB, avail, pct, m.Target)
		}
	}
}

func (sb *Sandbox) cmdTest(c *cmdCtx, args []string) {
	if len(args) > 0 && args[len(args)-1] == "]" {
		args = args[:len(args)-1]
	}
	if len(args) == 0 {
		c.exit = 1
		return
	}
	ok := false
	if len(args) == 2 {
		vp := c.session.resolveVPath(args[1])
		switch args[0] {
		case "-e":
			ok = sb.existsLocked(vp)
		case "-f":
			ok = sb.existsLocked(vp) && !sb.isDirLocked(vp)
		case "-d":
			ok = sb.isDirLocked(vp)
		case "-z":
			ok = args[1] == ""
		case "-n":
			ok = args[1] != ""
		case "-r":
			ok = sb.existsLocked(vp) && sb.canReadFileLocked(c.session, vp)
		case "-x":
			if m, e := sb.state.Meta[vp]; e {
				ok = m.Mode&0o111 != 0
			}
		}
	} else if len(args) == 3 {
		switch args[1] {
		case "=", "==":
			ok = args[0] == args[2]
		case "!=":
			ok = args[0] != args[2]
		case "-eq":
			a, _ := strconv.Atoi(args[0])
			b, _ := strconv.Atoi(args[2])
			ok = a == b
		case "-ne":
			a, _ := strconv.Atoi(args[0])
			b, _ := strconv.Atoi(args[2])
			ok = a != b
		case "-gt":
			a, _ := strconv.Atoi(args[0])
			b, _ := strconv.Atoi(args[2])
			ok = a > b
		case "-lt":
			a, _ := strconv.Atoi(args[0])
			b, _ := strconv.Atoi(args[2])
			ok = a < b
		case "-ge":
			a, _ := strconv.Atoi(args[0])
			b, _ := strconv.Atoi(args[2])
			ok = a >= b
		case "-le":
			a, _ := strconv.Atoi(args[0])
			b, _ := strconv.Atoi(args[2])
			ok = a <= b
		}
	}
	if !ok {
		c.exit = 1
	}
}
