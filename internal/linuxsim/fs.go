package linuxsim

import (
	"fmt"
	"os"
	"path"
	"path/filepath"
	"sort"
	"strings"
)

func (s *ShellSession) resolveVPath(p string) string {
	if p == "" {
		return s.Cwd
	}
	if p == "~" {
		return s.Env["HOME"]
	}
	if strings.HasPrefix(p, "~/") {
		p = path.Join(s.Env["HOME"], p[2:])
	}
	if !strings.HasPrefix(p, "/") {
		p = path.Join(s.Cwd, p)
	}
	return path.Clean(p)
}

func (sb *Sandbox) hostPath(vpath string) string {
	clean := path.Clean("/" + vpath)
	if clean == "/" {
		return filepath.Join(sb.rootDir, "rootfs")
	}
	return filepath.Join(sb.rootDir, "rootfs", filepath.FromSlash(strings.TrimPrefix(clean, "/")))
}

func (sb *Sandbox) resolveFollowLocked(vpath string) string {
	cur := path.Clean("/" + vpath)
	for i := 0; i < 8; i++ {
		m, ok := sb.state.Meta[cur]
		if !ok || m.Symlink == "" {
			return cur
		}
		target := m.Symlink
		if !strings.HasPrefix(target, "/") {
			target = path.Join(path.Dir(cur), target)
		}
		cur = path.Clean(target)
	}
	return cur
}

func (sb *Sandbox) ensureMetaLocked(vpath string, isDir bool) *FileMeta {
	clean := path.Clean("/" + vpath)
	if m, ok := sb.state.Meta[clean]; ok {
		return m
	}
	mode := uint32(0o644)
	if isDir {
		mode = 0o755
	}
	m := &FileMeta{UID: 0, GID: 0, Mode: mode, IsDir: isDir}
	sb.state.Meta[clean] = m
	return m
}

func (sb *Sandbox) mkdirAllLocked(vpath string, uid, gid int, mode uint32) error {
	clean := path.Clean("/" + vpath)
	if clean == "/" {
		sb.state.Meta["/"] = &FileMeta{UID: 0, GID: 0, Mode: 0o755, IsDir: true}
		return os.MkdirAll(sb.hostPath("/"), 0o755)
	}
	parts := strings.Split(strings.TrimPrefix(clean, "/"), "/")
	cur := ""
	for i, part := range parts {
		cur += "/" + part
		if err := os.MkdirAll(sb.hostPath(cur), 0o755); err != nil {
			return err
		}
		if _, ok := sb.state.Meta[cur]; !ok {
			if i == len(parts)-1 {
				sb.state.Meta[cur] = &FileMeta{UID: uid, GID: gid, Mode: mode, IsDir: true}
			} else {
				sb.state.Meta[cur] = &FileMeta{UID: 0, GID: 0, Mode: 0o755, IsDir: true}
			}
		}
	}
	return nil
}

func (sb *Sandbox) writeFileRawLocked(vpath, content string, uid, gid int, mode uint32) error {
	clean := path.Clean("/" + vpath)
	if err := sb.mkdirAllLocked(path.Dir(clean), 0, 0, 0o755); err != nil {
		return err
	}
	if err := os.WriteFile(sb.hostPath(clean), []byte(content), 0o644); err != nil {
		return err
	}
	if m, ok := sb.state.Meta[clean]; ok {
		m.IsDir = false
		if uid >= 0 {
			m.UID = uid
		}
		if gid >= 0 {
			m.GID = gid
		}
		if mode != 0 {
			m.Mode = mode
		}
	} else {
		if uid < 0 {
			uid = 0
		}
		if gid < 0 {
			gid = 0
		}
		if mode == 0 {
			mode = 0o644
		}
		sb.state.Meta[clean] = &FileMeta{UID: uid, GID: gid, Mode: mode}
	}
	return nil
}

func (sb *Sandbox) writeFileUserLocked(s *ShellSession, vpath, content string, appendMode bool) error {
	clean := path.Clean("/" + vpath)
	if m, ok := sb.state.Meta[clean]; ok && strings.Contains(m.Attrs, "i") {
		return fmt.Errorf("%s: Operation not permitted (immutable)", clean)
	}
	real := sb.resolveFollowLocked(clean)
	if m, ok := sb.state.Meta[real]; ok && strings.Contains(m.Attrs, "i") {
		return fmt.Errorf("%s: Operation not permitted (immutable)", real)
	}
	if !sb.canWriteFileLocked(s, real) {
		return fmt.Errorf("%s: Permission denied", clean)
	}
	if err := sb.mkdirAllLocked(path.Dir(real), 0, 0, 0o755); err != nil {
		return err
	}
	hp := sb.hostPath(real)
	if appendMode {
		f, err := os.OpenFile(hp, os.O_CREATE|os.O_WRONLY|os.O_APPEND, 0o644)
		if err != nil {
			return err
		}
		_, err = f.WriteString(content)
		_ = f.Close()
		if err != nil {
			return err
		}
	} else {
		if m, ok := sb.state.Meta[real]; ok && strings.Contains(m.Attrs, "a") {
			return fmt.Errorf("%s: Operation not permitted (append-only)", clean)
		}
		if err := os.WriteFile(hp, []byte(content), 0o644); err != nil {
			return err
		}
	}
	if _, ok := sb.state.Meta[real]; !ok {
		uid, gid := 0, 0
		if u, ok := sb.state.Users[s.User]; ok {
			uid, gid = u.UID, u.GID
		}
		sb.state.Meta[real] = &FileMeta{UID: uid, GID: gid, Mode: 0o666 &^ s.Umask}
	}
	return nil
}

func (sb *Sandbox) readFileLocked(vpath string) (string, error) {
	real := sb.resolveFollowLocked(vpath)
	if m, ok := sb.state.Meta[real]; ok && m.IsDir {
		return "", fmt.Errorf("%s: Is a directory", vpath)
	}
	switch real {
	case "/proc/version":
		return fmt.Sprintf("Linux version %s (gcc 13.2.0) #1 SMP PREEMPT_DYNAMIC x86_64 GNU/Linux\n", sb.state.Kernel), nil
	case "/proc/cpuinfo":
		return "processor\t: 0\nmodel name\t: Intel(R) Xeon(R) Platinum 8375C CPU @ 2.90GHz\n\nprocessor\t: 1\nmodel name\t: Intel(R) Xeon(R) Platinum 8375C CPU @ 2.90GHz\n", nil
	case "/proc/meminfo":
		return "MemTotal:        4012340 kB\nMemFree:         2145120 kB\nMemAvailable:    3102480 kB\nSwapTotal:       2097152 kB\n", nil
	case "/etc/hostname":
		return sb.state.Hostname + "\n", nil
	}
	raw, err := os.ReadFile(sb.hostPath(real))
	if err != nil {
		return "", fmt.Errorf("%s: No such file or directory", vpath)
	}
	return string(raw), nil
}

func (sb *Sandbox) existsLocked(vpath string) bool {
	clean := path.Clean("/" + vpath)
	if m, ok := sb.state.Meta[clean]; ok && m.Symlink != "" {
		return true
	}
	if clean == "/proc/version" || clean == "/proc/cpuinfo" || clean == "/proc/meminfo" {
		return true
	}
	_, err := os.Stat(sb.hostPath(clean))
	return err == nil
}

func (sb *Sandbox) isDirLocked(vpath string) bool {
	real := sb.resolveFollowLocked(vpath)
	if m, ok := sb.state.Meta[real]; ok {
		return m.IsDir
	}
	st, err := os.Stat(sb.hostPath(real))
	return err == nil && st.IsDir()
}

func (sb *Sandbox) listDirLocked(vpath string) ([]string, error) {
	real := sb.resolveFollowLocked(vpath)
	entries, err := os.ReadDir(sb.hostPath(real))
	if err != nil {
		return nil, fmt.Errorf("cannot access '%s': No such file or directory", vpath)
	}
	seen := map[string]bool{}
	var names []string
	for _, e := range entries {
		names = append(names, e.Name())
		seen[e.Name()] = true
	}
	for k, m := range sb.state.Meta {
		if m.Symlink != "" && path.Dir(k) == real {
			base := path.Base(k)
			if !seen[base] {
				names = append(names, base)
				seen[base] = true
			}
		}
	}
	sort.Strings(names)
	return names, nil
}

func (sb *Sandbox) removeLocked(vpath string, recursive bool) error {
	clean := path.Clean("/" + vpath)
	if clean == "/" {
		return fmt.Errorf("refusing to remove '/'")
	}
	if m, ok := sb.state.Meta[clean]; ok && strings.Contains(m.Attrs, "i") {
		return fmt.Errorf("cannot remove '%s': Operation not permitted (immutable)", clean)
	}
	if m, ok := sb.state.Meta[clean]; ok && m.Symlink != "" {
		delete(sb.state.Meta, clean)
		_ = os.Remove(sb.hostPath(clean))
		return nil
	}
	st, err := os.Stat(sb.hostPath(clean))
	if err != nil {
		return fmt.Errorf("cannot remove '%s': No such file or directory", clean)
	}
	if st.IsDir() && !recursive {
		return fmt.Errorf("cannot remove '%s': Is a directory", clean)
	}
	if err := os.RemoveAll(sb.hostPath(clean)); err != nil {
		return err
	}
	for k := range sb.state.Meta {
		if k == clean || strings.HasPrefix(k, clean+"/") {
			delete(sb.state.Meta, k)
		}
	}
	return nil
}

func (sb *Sandbox) canReadFileLocked(s *ShellSession, vpath string) bool {
	if s.User == "root" {
		return true
	}
	m, ok := sb.state.Meta[sb.resolveFollowLocked(vpath)]
	if !ok {
		return true
	}
	return sb.checkPermLocked(s, m, 4)
}

func (sb *Sandbox) canWriteFileLocked(s *ShellSession, vpath string) bool {
	if s.User == "root" {
		return true
	}
	real := sb.resolveFollowLocked(vpath)
	m, ok := sb.state.Meta[real]
	if !ok {
		pm, pok := sb.state.Meta[path.Dir(real)]
		if !pok {
			return true
		}
		return sb.checkPermLocked(s, pm, 2)
	}
	return sb.checkPermLocked(s, m, 2)
}

func (sb *Sandbox) checkPermLocked(s *ShellSession, m *FileMeta, want uint32) bool {
	if s.User == "root" {
		return true
	}
	if m.ACLs != nil {
		if p, ok := m.ACLs["u:"+s.User]; ok {
			return aclAllows(p, want)
		}
		for _, gn := range sb.userGroupsLocked(s.User) {
			if p, ok := m.ACLs["g:"+gn]; ok {
				return aclAllows(p, want)
			}
		}
	}
	u, ok := sb.state.Users[s.User]
	if !ok {
		return false
	}
	if u.UID == m.UID {
		return ((m.Mode >> 6) & want) == want
	}
	if u.GID == m.GID || sb.userInGroupLocked(s.User, sb.gidToNameLocked(m.GID)) {
		return ((m.Mode >> 3) & want) == want
	}
	return (m.Mode & want) == want
}

func aclAllows(spec string, want uint32) bool {
	switch want {
	case 4:
		return strings.Contains(spec, "r")
	case 2:
		return strings.Contains(spec, "w")
	case 1:
		return strings.Contains(spec, "x")
	}
	return false
}

func formatMode(mode uint32, isDir, isLink bool) string {
	b := []byte("----------")
	if isLink {
		b[0] = 'l'
	} else if isDir {
		b[0] = 'd'
	}
	flags := []struct {
		bit uint32
		idx int
		ch  byte
	}{
		{0o400, 1, 'r'}, {0o200, 2, 'w'}, {0o100, 3, 'x'},
		{0o040, 4, 'r'}, {0o020, 5, 'w'}, {0o010, 6, 'x'},
		{0o004, 7, 'r'}, {0o002, 8, 'w'}, {0o001, 9, 'x'},
	}
	for _, f := range flags {
		if mode&f.bit != 0 {
			b[f.idx] = f.ch
		}
	}
	if mode&0o4000 != 0 {
		if b[3] == 'x' {
			b[3] = 's'
		} else {
			b[3] = 'S'
		}
	}
	if mode&0o2000 != 0 {
		if b[6] == 'x' {
			b[6] = 's'
		} else {
			b[6] = 'S'
		}
	}
	if mode&0o1000 != 0 {
		if b[9] == 'x' {
			b[9] = 't'
		} else {
			b[9] = 'T'
		}
	}
	return string(b)
}

func (sb *Sandbox) walkFilesLocked(root string) []string {
	real := sb.resolveFollowLocked(root)
	var out []string
	seen := map[string]bool{}
	_ = filepath.WalkDir(sb.hostPath(real), func(p string, d os.DirEntry, err error) error {
		if err != nil {
			return nil
		}
		rel, err := filepath.Rel(filepath.Join(sb.rootDir, "rootfs"), p)
		if err != nil {
			return nil
		}
		vp := "/"
		if rel != "." {
			vp = "/" + filepath.ToSlash(rel)
		}
		if !seen[vp] {
			seen[vp] = true
			out = append(out, vp)
		}
		return nil
	})
	for k, m := range sb.state.Meta {
		if m.Symlink != "" && (k == real || strings.HasPrefix(k, real+"/") || real == "/") && !seen[k] {
			seen[k] = true
			out = append(out, k)
		}
	}
	sort.Strings(out)
	return out
}

func (sb *Sandbox) ReadFile(vpath string) (string, error) {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	return sb.readFileLocked(vpath)
}

func (sb *Sandbox) FileMeta(vpath string) (FileMeta, string, string, bool) {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	clean := path.Clean("/" + vpath)
	if !sb.existsLocked(clean) {
		return FileMeta{}, "", "", false
	}
	m, ok := sb.state.Meta[clean]
	if !ok {
		return FileMeta{UID: 0, GID: 0, Mode: 0o644}, "root", "root", true
	}
	return *m, sb.uidToNameLocked(m.UID), sb.gidToNameLocked(m.GID), true
}

func (sb *Sandbox) GetUser(name string) (User, []string, bool) {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	u, ok := sb.state.Users[name]
	if !ok {
		return User{}, nil, false
	}
	return *u, sb.userGroupsLocked(name), true
}

func (sb *Sandbox) GetGroup(name string) (Group, bool) {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	g, ok := sb.state.Groups[name]
	if !ok {
		return Group{}, false
	}
	cp := *g
	cp.Members = append([]string(nil), g.Members...)
	return cp, true
}

func (sb *Sandbox) GetUnit(name string) (Unit, bool) {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	if !strings.Contains(name, ".") {
		name += ".service"
	}
	u, ok := sb.state.Units[name]
	if !ok {
		return Unit{}, false
	}
	return *u, true
}

func (sb *Sandbox) StateSnapshot() State {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	return *sb.state
}

func (sb *Sandbox) RunAsRoot(cmd string) (string, string, int) {
	return sb.Exec(sb.NewSession("root"), cmd)
}
