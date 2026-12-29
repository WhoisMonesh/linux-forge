package linuxsim

import (
	"encoding/json"
	"fmt"
	"os"
	"path/filepath"
	"sort"
	"strings"
	"sync"
	"time"
)

type Sandbox struct {
	mu       sync.Mutex
	rootDir  string
	state    *State
	baseline map[string]string
	builtins map[string]cmdFunc
}

type State struct {
	Hostname      string                  `json:"hostname"`
	Distro        string                  `json:"distro"`
	Kernel        string                  `json:"kernel"`
	Timezone      string                  `json:"timezone"`
	BootTime      time.Time               `json:"bootTime"`
	NextPID       int                     `json:"nextPid"`
	NextUID       int                     `json:"nextUid"`
	NextGID       int                     `json:"nextGid"`
	Users         map[string]*User        `json:"users"`
	Groups        map[string]*Group       `json:"groups"`
	Meta          map[string]*FileMeta    `json:"meta"`
	Units         map[string]*Unit        `json:"units"`
	Processes     []*Process              `json:"processes"`
	UFWEnabled    bool                    `json:"ufwEnabled"`
	UFWDefault    string                  `json:"ufwDefault"`
	UFWRules      []UFWRule               `json:"ufwRules"`
	IPTables      []string                `json:"iptables"`
	FirewallD     []string                `json:"firewalld"`
	Sysctl        map[string]string       `json:"sysctl"`
	Packages      map[string]*Package     `json:"packages"`
	Disks         []*Disk                 `json:"disks"`
	PVs           map[string]*PV          `json:"pvs"`
	VGs           map[string]*VG          `json:"vgs"`
	LVs           map[string]*LV          `json:"lvs"`
	Mounts        []*Mount                `json:"mounts"`
	Swap          []string                `json:"swap"`
	Crontabs      map[string][]string     `json:"crontabs"`
	Containers    map[string]*Container   `json:"containers"`
	Images        []string                `json:"images"`
	DNSRecords    map[string]string       `json:"dnsRecords"`
	Interfaces    []NetIface              `json:"interfaces"`
	Routes        []string                `json:"routes"`
	Journal       []JournalEntry          `json:"journal"`
	History       []string                `json:"history"`
	AuditLog      []AuditEntry            `json:"auditLog,omitempty"`
	Repos         map[string]*GitRepo     `json:"repos"`
	HTTPEndpoints map[string]HTTPEndpoint `json:"httpEndpoints"`
}

type AuditEntry struct {
	Time     string `json:"time"`
	User     string `json:"user"`
	Cwd      string `json:"cwd"`
	Command  string `json:"command"`
	ExitCode int    `json:"exitCode"`
}

type User struct {
	Name       string `json:"name"`
	UID        int    `json:"uid"`
	GID        int    `json:"gid"`
	Comment    string `json:"comment"`
	Home       string `json:"home"`
	Shell      string `json:"shell"`
	Password   string `json:"password"`
	Locked     bool   `json:"locked"`
	LastChange string `json:"lastChange"`
	MinDays    int    `json:"minDays"`
	MaxDays    int    `json:"maxDays"`
	WarnDays   int    `json:"warnDays"`
	Inactive   int    `json:"inactive"`
	ExpireDate string `json:"expireDate"`
}

type Group struct {
	Name    string   `json:"name"`
	GID     int      `json:"gid"`
	Members []string `json:"members"`
}

type FileMeta struct {
	UID     int               `json:"uid"`
	GID     int               `json:"gid"`
	Mode    uint32            `json:"mode"`
	Symlink string            `json:"symlink,omitempty"`
	ACLs    map[string]string `json:"acls,omitempty"`
	Attrs   string            `json:"attrs,omitempty"`
	IsDir   bool              `json:"isDir,omitempty"`
}

type Unit struct {
	Name        string `json:"name"`
	Description string `json:"description"`
	LoadState   string `json:"loadState"`
	Active      string `json:"active"`
	SubState    string `json:"subState"`
	Enabled     bool   `json:"enabled"`
	MainPID     int    `json:"mainPid"`
	ExecStart   string `json:"execStart"`
	User        string `json:"user"`
	Restart     string `json:"restart"`
	Port        int    `json:"port"`
	Proto       string `json:"proto"`
	Schedule    string `json:"schedule,omitempty"`
}

type Process struct {
	PID     int     `json:"pid"`
	PPID    int     `json:"ppid"`
	User    string  `json:"user"`
	CPU     float64 `json:"cpu"`
	Mem     float64 `json:"mem"`
	VSZ     int     `json:"vsz"`
	RSS     int     `json:"rss"`
	TTY     string  `json:"tty"`
	Stat    string  `json:"stat"`
	Nice    int     `json:"nice"`
	Start   string  `json:"start"`
	Time    string  `json:"time"`
	Command string  `json:"command"`
	Port    int     `json:"port,omitempty"`
	Proto   string  `json:"proto,omitempty"`
}

type UFWRule struct {
	Num    int    `json:"num"`
	To     string `json:"to"`
	Action string `json:"action"`
	From   string `json:"from"`
}

type Package struct {
	Name        string `json:"name"`
	Version     string `json:"version"`
	Arch        string `json:"arch"`
	Installed   bool   `json:"installed"`
	Description string `json:"description"`
}

type Disk struct {
	Name   string `json:"name"`
	Size   string `json:"size"`
	Type   string `json:"type"`
	FSType string `json:"fsType,omitempty"`
	UUID   string `json:"uuid,omitempty"`
	Mount  string `json:"mount,omitempty"`
	Parent string `json:"parent,omitempty"`
	SizeGB int    `json:"sizeGb"`
}

type PV struct {
	Name   string `json:"name"`
	VG     string `json:"vg"`
	SizeGB int    `json:"sizeGb"`
	FreeGB int    `json:"freeGb"`
}

type VG struct {
	Name   string   `json:"name"`
	PVs    []string `json:"pvs"`
	SizeGB int      `json:"sizeGb"`
	FreeGB int      `json:"freeGb"`
}

type LV struct {
	Name   string `json:"name"`
	VG     string `json:"vg"`
	Path   string `json:"path"`
	SizeGB int    `json:"sizeGb"`
	FSType string `json:"fsType,omitempty"`
	UUID   string `json:"uuid,omitempty"`
	Mount  string `json:"mount,omitempty"`
}

type Mount struct {
	Source  string `json:"source"`
	Target  string `json:"target"`
	FSType  string `json:"fsType"`
	Options string `json:"options"`
	SizeGB  int    `json:"sizeGb"`
	UsedGB  int    `json:"usedGb"`
}

type Container struct {
	ID      string            `json:"id"`
	Name    string            `json:"name"`
	Image   string            `json:"image"`
	Status  string            `json:"status"`
	Running bool              `json:"running"`
	Ports   string            `json:"ports"`
	Command string            `json:"command"`
	Env     map[string]string `json:"env,omitempty"`
	Volumes []string          `json:"volumes,omitempty"`
	Logs    []string          `json:"logs,omitempty"`
}

type NetIface struct {
	Name  string `json:"name"`
	MAC   string `json:"mac"`
	IP    string `json:"ip"`
	CIDR  string `json:"cidr"`
	State string `json:"state"`
	MTU   int    `json:"mtu"`
}

type JournalEntry struct {
	Time    string `json:"time"`
	Unit    string `json:"unit"`
	Level   string `json:"level"`
	Message string `json:"message"`
}

type GitRepo struct {
	Path    string      `json:"path"`
	Branch  string      `json:"branch"`
	Staged  []string    `json:"staged"`
	Commits []GitCommit `json:"commits"`
	Remote  string      `json:"remote"`
}

type GitCommit struct {
	Hash    string `json:"hash"`
	Message string `json:"message"`
	Author  string `json:"author"`
	Time    string `json:"time"`
}

type HTTPEndpoint struct {
	Status  int               `json:"status"`
	Headers map[string]string `json:"headers,omitempty"`
	Body    string            `json:"body"`
}

type ShellSession struct {
	User      string
	UserStack []string
	Cwd       string
	Env       map[string]string
	Aliases   map[string]string
	LastExit  int
	Umask     uint32
	Hostname  string
}

func OpenSandbox(dir, hostname, defaultUser string) (*Sandbox, error) {
	if err := os.MkdirAll(filepath.Join(dir, "rootfs"), 0o755); err != nil {
		return nil, err
	}
	sb := &Sandbox{rootDir: dir}
	sb.registerBuiltins()
	if raw, err := os.ReadFile(filepath.Join(dir, "state.json")); err == nil {
		var st State
		if json.Unmarshal(raw, &st) == nil && st.Users != nil {
			sb.state = &st
			if hostname != "" {
				sb.state.Hostname = hostname
			}
			return sb, nil
		}
	}
	sb.state = defaultState(hostname)
	if err := sb.seedBaseFilesystemLocked(); err != nil {
		return nil, err
	}
	return sb, sb.saveLocked()
}

func (sb *Sandbox) Reset(hostname string) error {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	_ = os.RemoveAll(filepath.Join(sb.rootDir, "rootfs"))
	if err := os.MkdirAll(filepath.Join(sb.rootDir, "rootfs"), 0o755); err != nil {
		return err
	}
	if hostname == "" && sb.state != nil {
		hostname = sb.state.Hostname
	}
	sb.state = defaultState(hostname)
	if err := sb.seedBaseFilesystemLocked(); err != nil {
		return err
	}
	return sb.saveLocked()
}

func (sb *Sandbox) saveLocked() error {
	sb.syncIdentityFilesLocked()
	data, err := json.MarshalIndent(sb.state, "", "  ")
	if err != nil {
		return err
	}
	tmp := filepath.Join(sb.rootDir, "state.json.tmp")
	if err := os.WriteFile(tmp, data, 0o644); err != nil {
		return err
	}
	return os.Rename(tmp, filepath.Join(sb.rootDir, "state.json"))
}

func (sb *Sandbox) NewSession(user string) *ShellSession {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	if user == "" {
		user = "root"
	}
	u, ok := sb.state.Users[user]
	if !ok {
		user = "root"
		u = sb.state.Users["root"]
	}
	home := "/root"
	if u != nil && u.Home != "" {
		home = u.Home
	}
	env := map[string]string{
		"USER": user, "LOGNAME": user, "HOME": home, "SHELL": "/bin/bash",
		"PATH": "/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin",
		"TERM": "xterm-256color", "LANG": "en_US.UTF-8", "PWD": home,
	}
	if u != nil && u.Shell != "" {
		env["SHELL"] = u.Shell
	}
	return &ShellSession{
		User: user, Cwd: home, Env: env,
		Aliases: map[string]string{"ll": "ls -la", "la": "ls -A", "l": "ls -CF"},
		Umask: 0o022, Hostname: sb.state.Hostname,
	}
}

func (sb *Sandbox) syncIdentityFilesLocked() {
	var users []*User
	for _, u := range sb.state.Users {
		users = append(users, u)
	}
	sort.Slice(users, func(i, j int) bool { return users[i].UID < users[j].UID })
	var pwLines, shLines []string
	for _, u := range users {
		pwLines = append(pwLines, fmt.Sprintf("%s:x:%d:%d:%s:%s:%s", u.Name, u.UID, u.GID, u.Comment, u.Home, u.Shell))
		pw := u.Password
		if pw == "" {
			pw = "!"
		}
		if u.Locked && !strings.HasPrefix(pw, "!") {
			pw = "!" + pw
		}
		maxD := u.MaxDays
		if maxD == 0 {
			maxD = 99999
		}
		warnD := u.WarnDays
		if warnD == 0 {
			warnD = 7
		}
		shLines = append(shLines, fmt.Sprintf("%s:%s:%s:%d:%d:%d:::", u.Name, pw, u.LastChange, u.MinDays, maxD, warnD))
	}
	_ = sb.writeFileRawLocked("/etc/passwd", strings.Join(pwLines, "\n")+"\n", 0, 0, 0o644)
	_ = sb.writeFileRawLocked("/etc/shadow", strings.Join(shLines, "\n")+"\n", 0, 0, 0o640)

	var groups []*Group
	for _, g := range sb.state.Groups {
		groups = append(groups, g)
	}
	sort.Slice(groups, func(i, j int) bool { return groups[i].GID < groups[j].GID })
	var gLines []string
	for _, g := range groups {
		gLines = append(gLines, fmt.Sprintf("%s:x:%d:%s", g.Name, g.GID, strings.Join(g.Members, ",")))
	}
	_ = sb.writeFileRawLocked("/etc/group", strings.Join(gLines, "\n")+"\n", 0, 0, 0o644)
}

func (sb *Sandbox) addJournalLocked(unit, level, msg string) {
	sb.state.Journal = append(sb.state.Journal, JournalEntry{
		Time: time.Now().Format("Jan _2 15:04:05"), Unit: unit, Level: level, Message: msg,
	})
	if len(sb.state.Journal) > 500 {
		sb.state.Journal = sb.state.Journal[len(sb.state.Journal)-500:]
	}
}

func (sb *Sandbox) uidToNameLocked(uid int) string {
	for _, u := range sb.state.Users {
		if u.UID == uid {
			return u.Name
		}
	}
	return fmt.Sprintf("%d", uid)
}

func (sb *Sandbox) gidToNameLocked(gid int) string {
	for _, g := range sb.state.Groups {
		if g.GID == gid {
			return g.Name
		}
	}
	return fmt.Sprintf("%d", gid)
}

func (sb *Sandbox) userGroupsLocked(username string) []string {
	u, ok := sb.state.Users[username]
	if !ok {
		return nil
	}
	seen := map[string]bool{}
	var out []string
	if gn := sb.gidToNameLocked(u.GID); gn != "" {
		seen[gn] = true
		out = append(out, gn)
	}
	var names []string
	for name, g := range sb.state.Groups {
		for _, m := range g.Members {
			if m == username && !seen[name] {
				names = append(names, name)
				seen[name] = true
			}
		}
	}
	sort.Strings(names)
	return append(out, names...)
}

func (sb *Sandbox) userInGroupLocked(username, group string) bool {
	for _, g := range sb.userGroupsLocked(username) {
		if g == group {
			return true
		}
	}
	return false
}

type OverviewSnapshot struct {
	Hostname   string              `json:"hostname"`
	Distro     string              `json:"distro"`
	Kernel     string              `json:"kernel"`
	Uptime     string              `json:"uptime"`
	Users      []*User             `json:"users"`
	Groups     []*Group            `json:"groups"`
	Units      []*Unit             `json:"units"`
	Processes  []*Process          `json:"processes"`
	UFWEnabled bool                `json:"ufwEnabled"`
	UFWDefault string              `json:"ufwDefault"`
	UFWRules   []UFWRule           `json:"ufwRules"`
	Disks      []*Disk             `json:"disks"`
	VGs        []*VG               `json:"vgs"`
	LVs        []*LV               `json:"lvs"`
	Mounts     []*Mount            `json:"mounts"`
	Interfaces []NetIface          `json:"interfaces"`
	Containers []*Container        `json:"containers"`
	Crontabs   map[string][]string `json:"crontabs"`
	Sysctl     map[string]string   `json:"sysctl"`
	Journal    []JournalEntry      `json:"journal"`
}

func (sb *Sandbox) AuditEntries() []AuditEntry {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	out := make([]AuditEntry, len(sb.state.AuditLog))
	copy(out, sb.state.AuditLog)
	return out
}

func (sb *Sandbox) ClearAudit() {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	sb.state.AuditLog = nil
	_ = sb.saveLocked()
}

type LabFileInfo struct {
	Path  string `json:"path"`
	Size  int64  `json:"size"`
	Mode  string `json:"mode"`
	Lines int    `json:"lines"`
}

func (sb *Sandbox) ListLabFiles() []LabFileInfo {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	roots := []string{"/opt", "/etc/apache2", "/etc/nginx", "/etc/haproxy", "/etc/systemd/system", "/etc/ssh/sshd_config.d", "/etc/sysctl.d", "/etc/sudoers.d", "/etc/audit/rules.d", "/etc/bind", "/usr/local/bin"}
	seen := map[string]bool{}
	var out []LabFileInfo
	for _, r := range roots {
		hp := sb.hostPath(r)
		_ = filepath.WalkDir(hp, func(p string, d os.DirEntry, err error) error {
			if err != nil || d.IsDir() || len(out) >= 200 {
				return nil
			}
			rel, rerr := filepath.Rel(filepath.Join(sb.rootDir, "rootfs"), p)
			if rerr != nil {
				return nil
			}
			vp := "/" + filepath.ToSlash(rel)
			if seen[vp] {
				return nil
			}
			seen[vp] = true
			info, ierr := d.Info()
			if ierr != nil {
				return nil
			}
			mode := fmt.Sprintf("%04o", info.Mode().Perm())
			if m, ok := sb.state.Meta[vp]; ok {
				mode = fmt.Sprintf("%04o", m.Mode)
			}
			lines := 0
			if data, derr := os.ReadFile(p); derr == nil && len(data) < 128*1024 {
				lines = strings.Count(strings.TrimRight(string(data), "\n"), "\n") + 1
				if len(strings.TrimSpace(string(data))) == 0 {
					lines = 0
				}
			}
			out = append(out, LabFileInfo{Path: vp, Size: info.Size(), Mode: mode, Lines: lines})
			return nil
		})
	}
	sort.Slice(out, func(i, j int) bool { return out[i].Path < out[j].Path })
	return out
}

func (sb *Sandbox) Overview() OverviewSnapshot {
	sb.mu.Lock()
	defer sb.mu.Unlock()
	var users []*User
	for _, u := range sb.state.Users {
		if u.UID == 0 || u.UID >= 1000 || u.Name == "www-data" || u.Name == "sshd" {
			cp := *u
			users = append(users, &cp)
		}
	}
	sort.Slice(users, func(i, j int) bool { return users[i].UID < users[j].UID })
	var groups []*Group
	for _, g := range sb.state.Groups {
		if g.GID == 0 || g.GID == 27 || g.GID >= 1000 || g.Name == "wheel" || g.Name == "docker" || g.Name == "www-data" {
			cp := *g
			groups = append(groups, &cp)
		}
	}
	sort.Slice(groups, func(i, j int) bool { return groups[i].GID < groups[j].GID })
	var units []*Unit
	for _, u := range sb.state.Units {
		cp := *u
		units = append(units, &cp)
	}
	sort.Slice(units, func(i, j int) bool { return units[i].Name < units[j].Name })
	var vgs []*VG
	for _, v := range sb.state.VGs {
		cp := *v
		vgs = append(vgs, &cp)
	}
	var lvs []*LV
	for _, l := range sb.state.LVs {
		cp := *l
		lvs = append(lvs, &cp)
	}
	var ctrs []*Container
	for _, c := range sb.state.Containers {
		cp := *c
		ctrs = append(ctrs, &cp)
	}
	sort.Slice(ctrs, func(i, j int) bool { return ctrs[i].Name < ctrs[j].Name })
	jStart := max(0, len(sb.state.Journal)-40)
	return OverviewSnapshot{
		Hostname: sb.state.Hostname, Distro: sb.state.Distro, Kernel: sb.state.Kernel,
		Uptime: time.Since(sb.state.BootTime).Round(time.Second).String(),
		Users: users, Groups: groups, Units: units,
		Processes: append([]*Process(nil), sb.state.Processes...),
		UFWEnabled: sb.state.UFWEnabled, UFWDefault: sb.state.UFWDefault,
		UFWRules: append([]UFWRule(nil), sb.state.UFWRules...),
		Disks: append([]*Disk(nil), sb.state.Disks...),
		VGs: vgs, LVs: lvs, Mounts: append([]*Mount(nil), sb.state.Mounts...),
		Interfaces: append([]NetIface(nil), sb.state.Interfaces...),
		Containers: ctrs, Crontabs: sb.state.Crontabs, Sysctl: sb.state.Sysctl,
		Journal: append([]JournalEntry(nil), sb.state.Journal[jStart:]...),
	}
}
