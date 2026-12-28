package linuxsim

import (
	"fmt"
	"path"
	"sort"
	"strconv"
	"strings"
)

func (sb *Sandbox) requireRoot(c *cmdCtx, cmd string) bool {
	if c.session.User == "root" {
		return true
	}
	fmt.Fprintf(c.stderr, "%s: Permission denied (must be root — try 'sudo %s')\n", cmd, cmd)
	c.exit = 1
	return false
}

func (sb *Sandbox) userHasSudoLocked(username string) (allowed bool, nopass bool) {
	if username == "root" {
		return true, true
	}
	// Check /etc/sudoers and /etc/sudoers.d/*
	files := []string{"/etc/sudoers"}
	if names, err := sb.listDirLocked("/etc/sudoers.d"); err == nil {
		for _, n := range names {
			files = append(files, path.Join("/etc/sudoers.d", n))
		}
	}
	groups := sb.userGroupsLocked(username)
	inGroup := map[string]bool{}
	for _, g := range groups {
		inGroup[g] = true
	}
	for _, f := range files {
		raw, err := sb.readFileLocked(f)
		if err != nil {
			continue
		}
		for _, ln := range strings.Split(raw, "\n") {
			t := strings.TrimSpace(ln)
			if t == "" || strings.HasPrefix(t, "#") || strings.HasPrefix(t, "Defaults") {
				continue
			}
			fields := strings.Fields(t)
			if len(fields) < 2 {
				continue
			}
			who := fields[0]
			match := who == username
			if !match && strings.HasPrefix(who, "%") && inGroup[who[1:]] {
				match = true
			}
			if match {
				allowed = true
				if strings.Contains(t, "NOPASSWD:") {
					nopass = true
				}
			}
		}
	}
	return allowed, nopass
}

func (sb *Sandbox) cmdWhoami(c *cmdCtx, _ []string) {
	fmt.Fprintln(c.stdout, c.session.User)
}

func (sb *Sandbox) cmdID(c *cmdCtx, args []string) {
	target := c.session.User
	flagU, flagG, flagN, flagGG := false, false, false, false
	for _, a := range args {
		switch a {
		case "-u":
			flagU = true
		case "-g":
			flagG = true
		case "-G":
			flagGG = true
		case "-n":
			flagN = true
		default:
			if !strings.HasPrefix(a, "-") {
				target = a
			}
		}
	}
	u, ok := sb.state.Users[target]
	if !ok {
		fmt.Fprintf(c.stderr, "id: '%s': no such user\n", target)
		c.exit = 1
		return
	}
	if flagU {
		if flagN {
			fmt.Fprintln(c.stdout, u.Name)
		} else {
			fmt.Fprintln(c.stdout, u.UID)
		}
		return
	}
	if flagG {
		if flagN {
			fmt.Fprintln(c.stdout, sb.gidToNameLocked(u.GID))
		} else {
			fmt.Fprintln(c.stdout, u.GID)
		}
		return
	}
	gNames := sb.userGroupsLocked(target)
	if flagGG {
		if flagN {
			fmt.Fprintln(c.stdout, strings.Join(gNames, " "))
		} else {
			var gids []string
			for _, gn := range gNames {
				if g, ok := sb.state.Groups[gn]; ok {
					gids = append(gids, strconv.Itoa(g.GID))
				}
			}
			fmt.Fprintln(c.stdout, strings.Join(gids, " "))
		}
		return
	}
	var gParts []string
	for _, gn := range gNames {
		if g, ok := sb.state.Groups[gn]; ok {
			gParts = append(gParts, fmt.Sprintf("%d(%s)", g.GID, g.Name))
		}
	}
	fmt.Fprintf(c.stdout, "uid=%d(%s) gid=%d(%s) groups=%s\n",
		u.UID, u.Name, u.GID, sb.gidToNameLocked(u.GID), strings.Join(gParts, ","))
}

func (sb *Sandbox) cmdGroups(c *cmdCtx, args []string) {
	target := c.session.User
	if len(args) > 0 {
		target = args[0]
	}
	if _, ok := sb.state.Users[target]; !ok {
		fmt.Fprintf(c.stderr, "groups: '%s': no such user\n", target)
		c.exit = 1
		return
	}
	gs := sb.userGroupsLocked(target)
	fmt.Fprintf(c.stdout, "%s : %s\n", target, strings.Join(gs, " "))
}

func (sb *Sandbox) cmdSu(c *cmdCtx, args []string) {
	login := false
	target := "root"
	cmdStr := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-", "-l", "--login":
			login = true
		case "-c":
			if i+1 < len(args) {
				cmdStr = args[i+1]
				i++
			}
		default:
			if !strings.HasPrefix(args[i], "-") {
				target = args[i]
			}
		}
	}
	u, ok := sb.state.Users[target]
	if !ok {
		fmt.Fprintf(c.stderr, "su: user %s does not exist or the user entry does not contain all the required fields\n", target)
		c.exit = 1
		return
	}
	if cmdStr != "" {
		ns := &ShellSession{
			User:     target,
			Cwd:      u.Home,
			Env:      copyMap(c.session.Env),
			Aliases:  copyMap(c.session.Aliases),
			Umask:    c.session.Umask,
			Hostname: c.session.Hostname,
		}
		ns.Env["USER"] = target
		ns.Env["LOGNAME"] = target
		ns.Env["HOME"] = u.Home
		o, e, code := sb.execLinesLocked(ns, cmdStr)
		c.stdout.WriteString(o)
		c.stderr.WriteString(e)
		c.exit = code
		return
	}
	c.session.UserStack = append(c.session.UserStack, c.session.User)
	c.session.User = target
	c.session.Env["USER"] = target
	c.session.Env["LOGNAME"] = target
	c.session.Env["HOME"] = u.Home
	c.session.Env["SHELL"] = u.Shell
	if login {
		c.session.Cwd = u.Home
		c.session.Env["PWD"] = u.Home
	}
	sb.addJournalLocked("su", "info", fmt.Sprintf("session opened for user %s(uid=%d) by (uid=%d)", target, u.UID, 0))
}

func (sb *Sandbox) cmdSudo(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintln(c.stderr, "usage: sudo [-u user] [-i | -s | -l | command]")
		c.exit = 1
		return
	}
	target := "root"
	i := 0
	listMode := false
	loginShell := false
	for i < len(args) {
		switch args[i] {
		case "-u":
			if i+1 < len(args) {
				target = args[i+1]
				i += 2
				continue
			}
		case "-l":
			listMode = true
			i++
			continue
		case "-i", "-s":
			loginShell = true
			i++
			continue
		case "-E", "-H", "-n":
			i++
			continue
		}
		break
	}
	allowed, nopass := sb.userHasSudoLocked(c.session.User)
	if !allowed {
		fmt.Fprintf(c.stderr, "%s is not in the sudoers file. This incident will be reported.\n", c.session.User)
		sb.addJournalLocked("sudo", "warning", fmt.Sprintf("%s : user NOT in sudoers", c.session.User))
		c.exit = 1
		return
	}
	_ = nopass
	if listMode {
		fmt.Fprintf(c.stdout, "Matching Defaults entries for %s on %s:\n    env_reset, mail_badpass\n\nUser %s may run the following commands on %s:\n    (ALL : ALL) ALL\n", c.session.User, c.session.Hostname, c.session.User, c.session.Hostname)
		return
	}
	u, ok := sb.state.Users[target]
	if !ok {
		fmt.Fprintf(c.stderr, "sudo: unknown user %s\n", target)
		c.exit = 1
		return
	}
	if loginShell && i >= len(args) {
		c.session.UserStack = append(c.session.UserStack, c.session.User)
		c.session.User = target
		c.session.Env["USER"] = target
		c.session.Env["LOGNAME"] = target
		c.session.Env["HOME"] = u.Home
		c.session.Cwd = u.Home
		c.session.Env["PWD"] = u.Home
		return
	}
	if i >= len(args) {
		return
	}
	sb.addJournalLocked("sudo", "info", fmt.Sprintf("%s : TTY=pts/0 ; PWD=%s ; USER=%s ; COMMAND=%s", c.session.User, c.session.Cwd, target, strings.Join(args[i:], " ")))
	oldUser, oldHome, oldLog := c.session.User, c.session.Env["HOME"], c.session.Env["LOGNAME"]
	c.session.User = target
	c.session.Env["USER"] = target
	c.session.Env["LOGNAME"] = target
	c.session.Env["HOME"] = u.Home
	o, e, code := sb.execChainLocked(c.session, quoteArgs(args[i:]), c.stdin)
	c.session.User = oldUser
	c.session.Env["USER"] = oldUser
	c.session.Env["LOGNAME"] = oldLog
	c.session.Env["HOME"] = oldHome
	c.stdout.WriteString(o)
	c.stderr.WriteString(e)
	c.exit = code
}

func quoteArgs(args []string) string {
	var out []string
	for _, a := range args {
		if strings.ContainsAny(a, " \t'\"$") {
			out = append(out, "'"+strings.ReplaceAll(a, "'", "'\\''")+"'")
		} else {
			out = append(out, a)
		}
	}
	return strings.Join(out, " ")
}

func (sb *Sandbox) cmdUseradd(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "useradd") {
		return
	}
	createHome := false
	systemUser := false
	shell := "/bin/bash"
	comment := ""
	home := ""
	uid := -1
	primaryGroup := ""
	var suppGroups []string
	expire := ""
	username := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-m", "--create-home":
			createHome = true
		case "-M", "--no-create-home":
			createHome = false
		case "-r", "--system":
			systemUser = true
			shell = "/usr/sbin/nologin"
		case "-s", "--shell":
			if i+1 < len(args) {
				shell = args[i+1]
				i++
			}
		case "-c", "--comment":
			if i+1 < len(args) {
				comment = args[i+1]
				i++
			}
		case "-d", "--home-dir":
			if i+1 < len(args) {
				home = args[i+1]
				i++
			}
		case "-u", "--uid":
			if i+1 < len(args) {
				uid, _ = strconv.Atoi(args[i+1])
				i++
			}
		case "-g", "--gid":
			if i+1 < len(args) {
				primaryGroup = args[i+1]
				i++
			}
		case "-G", "--groups":
			if i+1 < len(args) {
				for _, g := range strings.Split(args[i+1], ",") {
					if g != "" {
						suppGroups = append(suppGroups, g)
					}
				}
				i++
			}
		case "-e", "--expiredate":
			if i+1 < len(args) {
				expire = args[i+1]
				i++
			}
		default:
			if !strings.HasPrefix(args[i], "-") {
				username = args[i]
			}
		}
	}
	if username == "" {
		fmt.Fprintln(c.stderr, "Usage: useradd [options] LOGIN")
		c.exit = 2
		return
	}
	if _, exists := sb.state.Users[username]; exists {
		fmt.Fprintf(c.stderr, "useradd: user '%s' already exists\n", username)
		c.exit = 9
		return
	}
	if uid < 0 {
		if systemUser {
			uid = 990
			for sb.uidUsedLocked(uid) {
				uid--
			}
		} else {
			uid = sb.state.NextUID
			sb.state.NextUID++
		}
	}
	gid := uid
	if primaryGroup != "" {
		if g, ok := sb.state.Groups[primaryGroup]; ok {
			gid = g.GID
		} else if n, err := strconv.Atoi(primaryGroup); err == nil {
			gid = n
		} else {
			fmt.Fprintf(c.stderr, "useradd: group '%s' does not exist\n", primaryGroup)
			c.exit = 6
			return
		}
	} else if _, exists := sb.state.Groups[username]; !exists {
		sb.state.Groups[username] = &Group{Name: username, GID: gid, Members: []string{username}}
	}
	if home == "" {
		if systemUser {
			home = "/nonexistent"
		} else {
			home = "/home/" + username
		}
	}
	for _, gn := range suppGroups {
		g, ok := sb.state.Groups[gn]
		if !ok {
			fmt.Fprintf(c.stderr, "useradd: group '%s' does not exist\n", gn)
			c.exit = 6
			return
		}
		if !sliceContains(g.Members, username) {
			g.Members = append(g.Members, username)
		}
	}
	sb.state.Users[username] = &User{
		Name:       username,
		UID:        uid,
		GID:        gid,
		Comment:    comment,
		Home:       home,
		Shell:      shell,
		Password:   "!",
		ExpireDate: expire,
		LastChange: "20084",
		MaxDays:    99999,
		WarnDays:   7,
	}
	if createHome && home != "/nonexistent" {
		_ = sb.mkdirAllLocked(home, uid, gid, 0o750)
		_ = sb.writeFileRawLocked(path.Join(home, ".bashrc"), "# ~/.bashrc\nexport EDITOR=nano\n", uid, gid, 0o644)
	}
	sb.addJournalLocked("useradd", "info", fmt.Sprintf("new user: name=%s, UID=%d, GID=%d, home=%s, shell=%s", username, uid, gid, home, shell))
}

func (sb *Sandbox) uidUsedLocked(uid int) bool {
	for _, u := range sb.state.Users {
		if u.UID == uid {
			return true
		}
	}
	return false
}

func (sb *Sandbox) cmdUsermod(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "usermod") {
		return
	}
	appendGroups := false
	var groups []string
	hasG := false
	shell, home, comment, primary, expire, newName := "", "", "", "", "", ""
	lock, unlock := false, false
	username := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-a":
			appendGroups = true
		case "-aG":
			appendGroups = true
			hasG = true
			if i+1 < len(args) {
				groups = splitCSV(args[i+1])
				i++
			}
		case "-G":
			hasG = true
			if i+1 < len(args) {
				groups = splitCSV(args[i+1])
				i++
			}
		case "-g":
			if i+1 < len(args) {
				primary = args[i+1]
				i++
			}
		case "-s":
			if i+1 < len(args) {
				shell = args[i+1]
				i++
			}
		case "-d":
			if i+1 < len(args) {
				home = args[i+1]
				i++
			}
		case "-c":
			if i+1 < len(args) {
				comment = args[i+1]
				i++
			}
		case "-e":
			if i+1 < len(args) {
				expire = args[i+1]
				i++
			}
		case "-l":
			if i+1 < len(args) {
				newName = args[i+1]
				i++
			}
		case "-L":
			lock = true
		case "-U":
			unlock = true
		case "-m":
		default:
			if !strings.HasPrefix(args[i], "-") {
				username = args[i]
			}
		}
	}
	u, ok := sb.state.Users[username]
	if !ok {
		fmt.Fprintf(c.stderr, "usermod: user '%s' does not exist\n", username)
		c.exit = 6
		return
	}
	if shell != "" {
		u.Shell = shell
	}
	if home != "" {
		u.Home = home
	}
	if comment != "" {
		u.Comment = comment
	}
	if expire != "" {
		u.ExpireDate = expire
	}
	if lock {
		u.Locked = true
	}
	if unlock {
		u.Locked = false
	}
	if primary != "" {
		if g, ok := sb.state.Groups[primary]; ok {
			u.GID = g.GID
		} else if n, err := strconv.Atoi(primary); err == nil {
			u.GID = n
		}
	}
	if hasG {
		if !appendGroups {
			for _, g := range sb.state.Groups {
				if g.GID != u.GID {
					g.Members = removeFromSlice(g.Members, username)
				}
			}
		}
		for _, gn := range groups {
			g, ok := sb.state.Groups[gn]
			if !ok {
				fmt.Fprintf(c.stderr, "usermod: group '%s' does not exist\n", gn)
				c.exit = 6
				return
			}
			if !sliceContains(g.Members, username) {
				g.Members = append(g.Members, username)
			}
		}
	}
	if newName != "" && newName != username {
		delete(sb.state.Users, username)
		u.Name = newName
		sb.state.Users[newName] = u
	}
}

func (sb *Sandbox) cmdUserdel(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "userdel") {
		return
	}
	removeHome := false
	username := ""
	for _, a := range args {
		if a == "-r" || a == "--remove" {
			removeHome = true
		} else if !strings.HasPrefix(a, "-") {
			username = a
		}
	}
	u, ok := sb.state.Users[username]
	if !ok {
		fmt.Fprintf(c.stderr, "userdel: user '%s' does not exist\n", username)
		c.exit = 6
		return
	}
	if username == "root" {
		fmt.Fprintln(c.stderr, "userdel: refusing to remove root")
		c.exit = 1
		return
	}
	if removeHome && u.Home != "" && u.Home != "/" && u.Home != "/nonexistent" {
		_ = sb.removeLocked(u.Home, true)
	}
	for _, g := range sb.state.Groups {
		g.Members = removeFromSlice(g.Members, username)
	}
	delete(sb.state.Users, username)
}

func (sb *Sandbox) cmdGroupadd(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "groupadd") {
		return
	}
	gid := -1
	name := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-g", "--gid":
			if i+1 < len(args) {
				gid, _ = strconv.Atoi(args[i+1])
				i++
			}
		case "-r", "-f":
		default:
			if !strings.HasPrefix(args[i], "-") {
				name = args[i]
			}
		}
	}
	if name == "" {
		fmt.Fprintln(c.stderr, "Usage: groupadd [options] GROUP")
		c.exit = 2
		return
	}
	if _, exists := sb.state.Groups[name]; exists {
		fmt.Fprintf(c.stderr, "groupadd: group '%s' already exists\n", name)
		c.exit = 9
		return
	}
	if gid < 0 {
		gid = sb.state.NextGID
		sb.state.NextGID++
	}
	sb.state.Groups[name] = &Group{Name: name, GID: gid, Members: []string{}}
}

func (sb *Sandbox) cmdGroupdel(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "groupdel") {
		return
	}
	if len(args) == 0 {
		fmt.Fprintln(c.stderr, "Usage: groupdel GROUP")
		c.exit = 2
		return
	}
	if _, ok := sb.state.Groups[args[0]]; !ok {
		fmt.Fprintf(c.stderr, "groupdel: group '%s' does not exist\n", args[0])
		c.exit = 6
		return
	}
	delete(sb.state.Groups, args[0])
}

func (sb *Sandbox) cmdGroupmod(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "groupmod") {
		return
	}
	newName := ""
	gid := -1
	name := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-n":
			if i+1 < len(args) {
				newName = args[i+1]
				i++
			}
		case "-g":
			if i+1 < len(args) {
				gid, _ = strconv.Atoi(args[i+1])
				i++
			}
		default:
			if !strings.HasPrefix(args[i], "-") {
				name = args[i]
			}
		}
	}
	g, ok := sb.state.Groups[name]
	if !ok {
		fmt.Fprintf(c.stderr, "groupmod: group '%s' does not exist\n", name)
		c.exit = 6
		return
	}
	if gid >= 0 {
		g.GID = gid
	}
	if newName != "" {
		delete(sb.state.Groups, name)
		g.Name = newName
		sb.state.Groups[newName] = g
	}
}

func (sb *Sandbox) cmdGpasswd(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "gpasswd") {
		return
	}
	mode := ""
	user, group := "", ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-a":
			mode = "add"
			if i+1 < len(args) {
				user = args[i+1]
				i++
			}
		case "-d":
			mode = "del"
			if i+1 < len(args) {
				user = args[i+1]
				i++
			}
		default:
			if !strings.HasPrefix(args[i], "-") {
				group = args[i]
			}
		}
	}
	g, ok := sb.state.Groups[group]
	if !ok {
		fmt.Fprintf(c.stderr, "gpasswd: group '%s' does not exist in /etc/group\n", group)
		c.exit = 1
		return
	}
	switch mode {
	case "add":
		if !sliceContains(g.Members, user) {
			g.Members = append(g.Members, user)
		}
		fmt.Fprintf(c.stdout, "Adding user %s to group %s\n", user, group)
	case "del":
		g.Members = removeFromSlice(g.Members, user)
		fmt.Fprintf(c.stdout, "Removing user %s from group %s\n", user, group)
	}
}

func (sb *Sandbox) cmdPasswd(c *cmdCtx, args []string) {
	lock, unlock, status := false, false, false
	maxD, minD, warnD := -1, -1, -1
	target := c.session.User
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-l", "--lock":
			lock = true
		case "-u", "--unlock":
			unlock = true
		case "-S", "--status":
			status = true
		case "-x":
			if i+1 < len(args) {
				maxD, _ = strconv.Atoi(args[i+1])
				i++
			}
		case "-n":
			if i+1 < len(args) {
				minD, _ = strconv.Atoi(args[i+1])
				i++
			}
		case "-w":
			if i+1 < len(args) {
				warnD, _ = strconv.Atoi(args[i+1])
				i++
			}
		default:
			if !strings.HasPrefix(args[i], "-") {
				target = args[i]
			}
		}
	}
	u, ok := sb.state.Users[target]
	if !ok {
		fmt.Fprintf(c.stderr, "passwd: user '%s' does not exist\n", target)
		c.exit = 1
		return
	}
	if status {
		st := "P"
		if u.Locked || u.Password == "!" || u.Password == "*" {
			st = "L"
		}
		fmt.Fprintf(c.stdout, "%s %s 2026-12-28 %d %d %d -1\n", u.Name, st, u.MinDays, u.MaxDays, u.WarnDays)
		return
	}
	if target != c.session.User && !sb.requireRoot(c, "passwd") {
		return
	}
	if lock {
		u.Locked = true
		fmt.Fprintln(c.stdout, "passwd: password expiry information changed.")
		return
	}
	if unlock {
		u.Locked = false
		fmt.Fprintln(c.stdout, "passwd: password expiry information changed.")
		return
	}
	if maxD >= 0 {
		u.MaxDays = maxD
	}
	if minD >= 0 {
		u.MinDays = minD
	}
	if warnD >= 0 {
		u.WarnDays = warnD
	}
	u.Password = "$6$rounds=5000$lab$set"
	u.Locked = false
	fmt.Fprintln(c.stdout, "passwd: password updated successfully")
}

func (sb *Sandbox) cmdChage(c *cmdCtx, args []string) {
	list := false
	maxD, minD, warnD, inactive := -1, -1, -1, -1
	expire := ""
	target := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-l", "--list":
			list = true
		case "-M", "--maxdays":
			if i+1 < len(args) {
				maxD, _ = strconv.Atoi(args[i+1])
				i++
			}
		case "-m", "--mindays":
			if i+1 < len(args) {
				minD, _ = strconv.Atoi(args[i+1])
				i++
			}
		case "-W", "--warndays":
			if i+1 < len(args) {
				warnD, _ = strconv.Atoi(args[i+1])
				i++
			}
		case "-I", "--inactive":
			if i+1 < len(args) {
				inactive, _ = strconv.Atoi(args[i+1])
				i++
			}
		case "-E", "--expiredate":
			if i+1 < len(args) {
				expire = args[i+1]
				i++
			}
		case "-d", "--lastday":
			if i+1 < len(args) {
				i++
			}
		default:
			if !strings.HasPrefix(args[i], "-") {
				target = args[i]
			}
		}
	}
	u, ok := sb.state.Users[target]
	if !ok {
		fmt.Fprintf(c.stderr, "chage: user '%s' does not exist in /etc/passwd\n", target)
		c.exit = 1
		return
	}
	if list {
		exp := "never"
		if u.ExpireDate != "" {
			exp = u.ExpireDate
		}
		fmt.Fprintf(c.stdout, "Last password change\t\t\t\t\t: Dec 28, 2026\nPassword expires\t\t\t\t\t: never\nPassword inactive\t\t\t\t\t: never\nAccount expires\t\t\t\t\t\t: %s\nMinimum number of days between password change\t\t: %d\nMaximum number of days between password change\t\t: %d\nNumber of days of warning before password expires\t: %d\n",
			exp, u.MinDays, u.MaxDays, u.WarnDays)
		return
	}
	if !sb.requireRoot(c, "chage") {
		return
	}
	if maxD >= 0 {
		u.MaxDays = maxD
	}
	if minD >= 0 {
		u.MinDays = minD
	}
	if warnD >= 0 {
		u.WarnDays = warnD
	}
	if inactive >= 0 {
		u.Inactive = inactive
	}
	if expire != "" {
		u.ExpireDate = expire
	}
}

func (sb *Sandbox) cmdChpasswd(c *cmdCtx, _ []string) {
	if !sb.requireRoot(c, "chpasswd") {
		return
	}
	for _, ln := range strings.Split(c.stdin, "\n") {
		parts := strings.SplitN(strings.TrimSpace(ln), ":", 2)
		if len(parts) != 2 {
			continue
		}
		if u, ok := sb.state.Users[parts[0]]; ok {
			u.Password = "$6$rounds=5000$chp$set"
			u.Locked = false
		}
	}
}

func (sb *Sandbox) cmdVisudo(c *cmdCtx, args []string) {
	checkOnly := false
	file := "/etc/sudoers"
	for i := 0; i < len(args); i++ {
		if args[i] == "-c" {
			checkOnly = true
		} else if args[i] == "-f" && i+1 < len(args) {
			file = c.session.resolveVPath(args[i+1])
			i++
		}
	}
	if checkOnly {
		raw, err := sb.readFileLocked(file)
		if err != nil {
			fmt.Fprintf(c.stderr, "visudo: %s: %s\n", file, err)
			c.exit = 1
			return
		}
		for idx, ln := range strings.Split(raw, "\n") {
			t := strings.TrimSpace(ln)
			if t == "" || strings.HasPrefix(t, "#") || strings.HasPrefix(t, "Defaults") {
				continue
			}
			if !strings.Contains(t, "ALL") && !strings.Contains(t, "NOPASSWD") && !strings.Contains(t, "/") {
				fmt.Fprintf(c.stderr, ">>> %s: syntax error near line %d <<<\n", file, idx+1)
				c.exit = 1
				return
			}
		}
		fmt.Fprintf(c.stdout, "%s: parsed OK\n", file)
		return
	}
	fmt.Fprintln(c.stdout, "Hint: use 'nano /etc/sudoers.d/<name>' then 'visudo -cf /etc/sudoers.d/<name>' to validate.")
}

func (sb *Sandbox) cmdGetent(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintln(c.stderr, "usage: getent database [key ...]")
		c.exit = 2
		return
	}
	db := args[0]
	key := ""
	if len(args) > 1 {
		key = args[1]
	}
	switch db {
	case "passwd":
		var names []string
		for k := range sb.state.Users {
			names = append(names, k)
		}
		sort.Strings(names)
		for _, n := range names {
			if key != "" && key != n {
				continue
			}
			u := sb.state.Users[n]
			fmt.Fprintf(c.stdout, "%s:x:%d:%d:%s:%s:%s\n", u.Name, u.UID, u.GID, u.Comment, u.Home, u.Shell)
		}
	case "group":
		var names []string
		for k := range sb.state.Groups {
			names = append(names, k)
		}
		sort.Strings(names)
		for _, n := range names {
			if key != "" && key != n {
				continue
			}
			g := sb.state.Groups[n]
			fmt.Fprintf(c.stdout, "%s:x:%d:%s\n", g.Name, g.GID, strings.Join(g.Members, ","))
		}
	case "hosts":
		if raw, err := sb.readFileLocked("/etc/hosts"); err == nil {
			for _, ln := range strings.Split(raw, "\n") {
				if key == "" || strings.Contains(ln, key) {
					if ln != "" {
						fmt.Fprintln(c.stdout, ln)
					}
				}
			}
		}
	}
}

func (sb *Sandbox) cmdWho(c *cmdCtx, _ []string) {
	fmt.Fprintf(c.stdout, "%-10s pts/0        2026-12-28 14:22 (10.20.30.5)\n", c.session.User)
}

func (sb *Sandbox) cmdLast(c *cmdCtx, _ []string) {
	fmt.Fprintf(c.stdout, "%-10s pts/0        10.20.30.5       Mon Dec 28 14:22   still logged in\n", c.session.User)
	fmt.Fprintln(c.stdout, "ops        pts/1        10.20.30.5       Mon Dec 28 12:15 - 13:40  (01:25)")
	fmt.Fprintln(c.stdout, "reboot     system boot  6.8.0-51-generic Mon Dec 28 12:08   still running")
}

func (sb *Sandbox) cmdSSHKeygen(c *cmdCtx, args []string) {
	keyType := "ed25519"
	outPath := path.Join(c.session.Env["HOME"], ".ssh/id_ed25519")
	comment := c.session.User + "@" + c.session.Hostname
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-t":
			if i+1 < len(args) {
				keyType = args[i+1]
				i++
			}
		case "-f":
			if i+1 < len(args) {
				outPath = c.session.resolveVPath(args[i+1])
				i++
			}
		case "-C":
			if i+1 < len(args) {
				comment = args[i+1]
				i++
			}
		case "-N", "-b":
			i++
		}
	}
	priv := fmt.Sprintf("-----BEGIN OPENSSH PRIVATE KEY-----\nlinux-forge-simulated-%s-private-key-%s\n-----END OPENSSH PRIVATE KEY-----\n", keyType, comment)
	pub := fmt.Sprintf("ssh-%s AAAAC3NzaC1lZDI1NTE5AAAAIMockKeyForLinuxForgeLab %s\n", keyType, comment)
	_ = sb.mkdirAllLocked(path.Dir(outPath), 0, 0, 0o700)
	_ = sb.writeFileUserLocked(c.session, outPath, priv, false)
	if m, ok := sb.state.Meta[outPath]; ok {
		m.Mode = 0o600
	}
	_ = sb.writeFileUserLocked(c.session, outPath+".pub", pub, false)
	if m, ok := sb.state.Meta[outPath+".pub"]; ok {
		m.Mode = 0o644
	}
	fmt.Fprintf(c.stdout, "Generating public/private %s key pair.\nYour identification has been saved in %s\nYour public key has been saved in %s.pub\n", keyType, outPath, outPath)
}

func (sb *Sandbox) cmdSSH(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintln(c.stderr, "usage: ssh [user@]hostname [command]")
		c.exit = 255
		return
	}
	target := args[len(args)-1]
	fmt.Fprintf(c.stdout, "Simulated SSH connection to %s (use 'sshd_config' and 'ufw' to configure SSH hardening).\n", target)
}

func (sb *Sandbox) cmdExit(c *cmdCtx, _ []string) {
	if len(c.session.UserStack) > 0 {
		prev := c.session.UserStack[len(c.session.UserStack)-1]
		c.session.UserStack = c.session.UserStack[:len(c.session.UserStack)-1]
		c.session.User = prev
		if u, ok := sb.state.Users[prev]; ok {
			c.session.Env["USER"] = prev
			c.session.Env["LOGNAME"] = prev
			c.session.Env["HOME"] = u.Home
			c.session.Cwd = u.Home
			c.session.Env["PWD"] = u.Home
		}
		fmt.Fprintln(c.stdout, "logout")
		return
	}
	fmt.Fprintln(c.stdout, "(root shell remains active in lab terminal)")
}

func splitCSV(s string) []string {
	var out []string
	for _, p := range strings.Split(s, ",") {
		p = strings.TrimSpace(p)
		if p != "" {
			out = append(out, p)
		}
	}
	return out
}

func sliceContains(s []string, v string) bool {
	for _, x := range s {
		if x == v {
			return true
		}
	}
	return false
}

func removeFromSlice(s []string, v string) []string {
	var out []string
	for _, x := range s {
		if x != v {
			out = append(out, x)
		}
	}
	return out
}

func copyMap(m map[string]string) map[string]string {
	cp := make(map[string]string, len(m))
	for k, v := range m {
		cp[k] = v
	}
	return cp
}
