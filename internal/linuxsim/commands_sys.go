package linuxsim

import (
	"crypto/sha256"
	"encoding/hex"
	"fmt"
	"path"
	"sort"
	"strconv"
	"strings"
	"time"
)

func (sb *Sandbox) cmdPS(c *cmdCtx, _ []string) {
	fmt.Fprintln(c.stdout, "USER       PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND")
	for _, p := range sb.state.Processes {
		fmt.Fprintf(c.stdout, "%-8s %5d %4.1f %4.1f %6d %5d %-8s %-4s %-5s %6s %s\n",
			p.User, p.PID, p.CPU, p.Mem, p.VSZ, p.RSS, p.TTY, p.Stat, p.Start, p.Time, p.Command)
	}
}

func (sb *Sandbox) cmdTop(c *cmdCtx, _ []string) {
	up := time.Since(sb.state.BootTime).Round(time.Minute)
	fmt.Fprintf(c.stdout, "top - %s up %s,  1 user,  load average: 0.24, 0.18, 0.14\n", time.Now().Format("15:04:05"), up)
	fmt.Fprintf(c.stdout, "Tasks: %3d total,   1 running, %3d sleeping,   0 stopped,   0 zombie\n", len(sb.state.Processes), len(sb.state.Processes)-1)
	fmt.Fprintln(c.stdout, "%Cpu(s):  2.1 us,  0.8 sy,  0.0 ni, 96.9 id,  0.2 wa,  0.0 hi,  0.0 si")
	fmt.Fprintln(c.stdout, "MiB Mem :   3918.3 total,   2094.8 free,    891.2 used,    932.3 buff/cache")
	fmt.Fprintln(c.stdout)
	fmt.Fprintln(c.stdout, "  PID USER      PR  NI    VIRT    RES    SHR S  %CPU  %MEM     TIME+ COMMAND")
	for _, p := range sb.state.Processes {
		fmt.Fprintf(c.stdout, "%5d %-8s  20 %3d %7d %6d   4200 S %5.1f %5.1f %9s %s\n",
			p.PID, p.User, p.Nice, p.VSZ, p.RSS, p.CPU, p.Mem, p.Time, p.Command)
	}
}

func (sb *Sandbox) cmdKill(c *cmdCtx, args []string) {
	var pids []int
	for _, a := range args {
		if strings.HasPrefix(a, "-") {
			continue
		}
		if pid, err := strconv.Atoi(a); err == nil {
			pids = append(pids, pid)
		}
	}
	for _, pid := range pids {
		found := false
		for i, p := range sb.state.Processes {
			if p.PID == pid {
				if p.PID == 1 {
					fmt.Fprintln(c.stderr, "kill: refusing to kill PID 1")
					c.exit = 1
					continue
				}
				sb.state.Processes = append(sb.state.Processes[:i], sb.state.Processes[i+1:]...)
				found = true
				for _, u := range sb.state.Units {
					if u.MainPID == pid {
						u.Active = "inactive"
						u.SubState = "dead"
						u.MainPID = 0
					}
				}
				break
			}
		}
		if !found {
			fmt.Fprintf(c.stderr, "bash: kill: (%d) - No such process\n", pid)
			c.exit = 1
		}
	}
}

func (sb *Sandbox) cmdPKill(c *cmdCtx, args []string) {
	pat := ""
	for _, a := range args {
		if !strings.HasPrefix(a, "-") {
			pat = a
		}
	}
	if pat == "" {
		c.exit = 1
		return
	}
	var keep []*Process
	killed := 0
	for _, p := range sb.state.Processes {
		if p.PID != 1 && strings.Contains(p.Command, pat) {
			killed++
			for _, u := range sb.state.Units {
				if u.MainPID == p.PID {
					u.Active = "inactive"
					u.SubState = "dead"
					u.MainPID = 0
				}
			}
			continue
		}
		keep = append(keep, p)
	}
	sb.state.Processes = keep
	if killed == 0 {
		c.exit = 1
	}
}

func (sb *Sandbox) cmdPGrep(c *cmdCtx, args []string) {
	full := false
	pat := ""
	for _, a := range args {
		if a == "-a" || a == "-l" || a == "-f" {
			full = true
		} else if !strings.HasPrefix(a, "-") {
			pat = a
		}
	}
	found := false
	for _, p := range sb.state.Processes {
		if pat == "" || strings.Contains(p.Command, pat) {
			found = true
			if full {
				fmt.Fprintf(c.stdout, "%d %s\n", p.PID, p.Command)
			} else {
				fmt.Fprintln(c.stdout, p.PID)
			}
		}
	}
	if !found {
		c.exit = 1
	}
}

func (sb *Sandbox) cmdRenice(c *cmdCtx, args []string) {
	if len(args) < 3 {
		return
	}
	val, _ := strconv.Atoi(args[0])
	pid, _ := strconv.Atoi(args[2])
	for _, p := range sb.state.Processes {
		if p.PID == pid {
			p.Nice = val
			fmt.Fprintf(c.stdout, "%d (process ID) old priority 0, new priority %d\n", pid, val)
			return
		}
	}
	fmt.Fprintf(c.stderr, "renice: failed to set priority for %d: No such process\n", pid)
	c.exit = 1
}

func (sb *Sandbox) cmdSystemctl(c *cmdCtx, args []string) {
	if len(args) == 0 {
		args = []string{"list-units"}
	}
	sub := args[0]
	normUnit := func(n string) string {
		if !strings.Contains(n, ".") {
			return n + ".service"
		}
		return n
	}
	switch sub {
	case "daemon-reload":
		// Discover newly created unit files in /etc/systemd/system/
		if names, err := sb.listDirLocked("/etc/systemd/system"); err == nil {
			for _, n := range names {
				if strings.HasSuffix(n, ".service") || strings.HasSuffix(n, ".timer") {
					if _, exists := sb.state.Units[n]; !exists {
						raw, _ := sb.readFileLocked(path.Join("/etc/systemd/system", n))
						desc := "Custom unit " + n
						execStart := "/bin/true"
						user := "root"
						restart := "on-failure"
						for _, ln := range strings.Split(raw, "\n") {
							if strings.HasPrefix(ln, "Description=") {
								desc = strings.TrimPrefix(ln, "Description=")
							} else if strings.HasPrefix(ln, "ExecStart=") {
								execStart = strings.TrimPrefix(ln, "ExecStart=")
							} else if strings.HasPrefix(ln, "User=") {
								user = strings.TrimPrefix(ln, "User=")
							} else if strings.HasPrefix(ln, "Restart=") {
								restart = strings.TrimPrefix(ln, "Restart=")
							}
						}
						sb.state.Units[n] = &Unit{
							Name: n, Description: desc, LoadState: "loaded",
							Active: "inactive", SubState: "dead", Enabled: false,
							ExecStart: execStart, User: user, Restart: restart,
						}
					}
				}
			}
		}
		sb.addJournalLocked("systemd", "info", "Reloading daemon units.")
	case "list-units":
		fmt.Fprintln(c.stdout, "UNIT                        LOAD   ACTIVE   SUB     DESCRIPTION")
		var names []string
		for k := range sb.state.Units {
			names = append(names, k)
		}
		sort.Strings(names)
		for _, k := range names {
			u := sb.state.Units[k]
			fmt.Fprintf(c.stdout, "%-27s %-6s %-8s %-7s %s\n", u.Name, u.LoadState, u.Active, u.SubState, u.Description)
		}
	case "list-unit-files":
		fmt.Fprintln(c.stdout, "UNIT FILE                   STATE")
		var names []string
		for k := range sb.state.Units {
			names = append(names, k)
		}
		sort.Strings(names)
		for _, k := range names {
			u := sb.state.Units[k]
			st := "disabled"
			if u.LoadState == "masked" {
				st = "masked"
			} else if u.Enabled {
				st = "enabled"
			}
			fmt.Fprintf(c.stdout, "%-27s %s\n", u.Name, st)
		}
	case "list-timers":
		fmt.Fprintln(c.stdout, "NEXT                        LEFT       UNIT                        ACTIVATES")
		for _, u := range sb.state.Units {
			if strings.HasSuffix(u.Name, ".timer") {
				fmt.Fprintf(c.stdout, "Mon 2026-12-28 16:00:00 UTC 8min left  %-27s %s\n", u.Name, strings.TrimSuffix(u.Name, ".timer")+".service")
			}
		}
	case "status":
		if len(args) < 2 {
			fmt.Fprintf(c.stdout, "● %s\n    State: running\n    Units: %d loaded\n", sb.state.Hostname, len(sb.state.Units))
			return
		}
		name := normUnit(args[1])
		u, ok := sb.state.Units[name]
		if !ok {
			fmt.Fprintf(c.stderr, "Unit %s could not be found.\n", name)
			c.exit = 4
			return
		}
		en := "disabled"
		if u.Enabled {
			en = "enabled"
		}
		dot := "●"
		if u.Active != "active" {
			dot = "○"
		}
		fmt.Fprintf(c.stdout, "%s %s - %s\n   Loaded: %s (/etc/systemd/system/%s; %s)\n   Active: %s (%s)\n Main PID: %d\n",
			dot, u.Name, u.Description, u.LoadState, u.Name, en, u.Active, u.SubState, u.MainPID)
		if u.Active != "active" {
			c.exit = 3
		}
	case "start", "restart", "reload":
		if !sb.requireRoot(c, "systemctl") || len(args) < 2 {
			return
		}
		name := normUnit(args[1])
		u, ok := sb.state.Units[name]
		if !ok {
			// Auto-load unit file if present
			if sb.existsLocked("/etc/systemd/system/" + name) {
				sb.cmdSystemctl(c, []string{"daemon-reload"})
				u, ok = sb.state.Units[name]
			}
			if !ok {
				fmt.Fprintf(c.stderr, "Failed to %s %s: Unit %s not found.\n", sub, name, name)
				c.exit = 5
				return
			}
		}
		if u.LoadState == "masked" {
			fmt.Fprintf(c.stderr, "Failed to %s %s: Unit %s is masked.\n", sub, name, name)
			c.exit = 1
			return
		}
		u.Active = "active"
		u.SubState = "running"
		if u.MainPID == 0 {
			pid := sb.state.NextPID
			sb.state.NextPID++
			u.MainPID = pid
			sb.state.Processes = append(sb.state.Processes, &Process{
				PID: pid, PPID: 1, User: u.User, CPU: 0.1, Mem: 0.2, VSZ: 24100, RSS: 9200,
				TTY: "?", Stat: "Ss", Start: time.Now().Format("15:04"), Time: "0:00",
				Command: u.ExecStart, Port: u.Port, Proto: u.Proto,
			})
		}
		sb.addJournalLocked(u.Name, "info", fmt.Sprintf("%s %s.", strings.Title(sub), u.Description))
	case "stop":
		if !sb.requireRoot(c, "systemctl") || len(args) < 2 {
			return
		}
		name := normUnit(args[1])
		u, ok := sb.state.Units[name]
		if !ok {
			fmt.Fprintf(c.stderr, "Failed to stop %s: Unit %s not found.\n", name, name)
			c.exit = 5
			return
		}
		u.Active = "inactive"
		u.SubState = "dead"
		if u.MainPID > 0 {
			for i, p := range sb.state.Processes {
				if p.PID == u.MainPID {
					sb.state.Processes = append(sb.state.Processes[:i], sb.state.Processes[i+1:]...)
					break
				}
			}
			u.MainPID = 0
		}
		sb.addJournalLocked(u.Name, "info", fmt.Sprintf("Stopped %s.", u.Description))
	case "enable":
		if !sb.requireRoot(c, "systemctl") || len(args) < 2 {
			return
		}
		nowFlag := false
		unitArg := ""
		for _, a := range args[1:] {
			if a == "--now" {
				nowFlag = true
			} else if !strings.HasPrefix(a, "-") {
				unitArg = a
			}
		}
		name := normUnit(unitArg)
		if _, ok := sb.state.Units[name]; !ok && sb.existsLocked("/etc/systemd/system/"+name) {
			sb.cmdSystemctl(c, []string{"daemon-reload"})
		}
		u, ok := sb.state.Units[name]
		if !ok {
			fmt.Fprintf(c.stderr, "Failed to enable unit: Unit file %s does not exist.\n", name)
			c.exit = 1
			return
		}
		u.Enabled = true
		fmt.Fprintf(c.stdout, "Created symlink /etc/systemd/system/multi-user.target.wants/%s -> /etc/systemd/system/%s.\n", u.Name, u.Name)
		if nowFlag {
			sb.cmdSystemctl(c, []string{"start", name})
		}
	case "disable":
		if !sb.requireRoot(c, "systemctl") || len(args) < 2 {
			return
		}
		name := normUnit(args[1])
		if u, ok := sb.state.Units[name]; ok {
			u.Enabled = false
			fmt.Fprintf(c.stdout, "Removed /etc/systemd/system/multi-user.target.wants/%s.\n", u.Name)
		}
	case "mask":
		if !sb.requireRoot(c, "systemctl") || len(args) < 2 {
			return
		}
		name := normUnit(args[1])
		if u, ok := sb.state.Units[name]; ok {
			u.LoadState = "masked"
			u.Enabled = false
			u.Active = "inactive"
			u.SubState = "dead"
			fmt.Fprintf(c.stdout, "Created symlink /etc/systemd/system/%s -> /dev/null.\n", u.Name)
		}
	case "unmask":
		if !sb.requireRoot(c, "systemctl") || len(args) < 2 {
			return
		}
		name := normUnit(args[1])
		if u, ok := sb.state.Units[name]; ok {
			u.LoadState = "loaded"
			fmt.Fprintf(c.stdout, "Removed /etc/systemd/system/%s.\n", u.Name)
		}
	case "is-active":
		if len(args) < 2 {
			c.exit = 1
			return
		}
		u, ok := sb.state.Units[normUnit(args[1])]
		if !ok {
			fmt.Fprintln(c.stdout, "inactive")
			c.exit = 3
			return
		}
		fmt.Fprintln(c.stdout, u.Active)
		if u.Active != "active" {
			c.exit = 3
		}
	case "is-enabled":
		if len(args) < 2 {
			c.exit = 1
			return
		}
		u, ok := sb.state.Units[normUnit(args[1])]
		if !ok {
			fmt.Fprintln(c.stdout, "not-found")
			c.exit = 1
			return
		}
		if u.LoadState == "masked" {
			fmt.Fprintln(c.stdout, "masked")
			c.exit = 1
		} else if u.Enabled {
			fmt.Fprintln(c.stdout, "enabled")
		} else {
			fmt.Fprintln(c.stdout, "disabled")
			c.exit = 1
		}
	case "cat":
		if len(args) < 2 {
			return
		}
		name := normUnit(args[1])
		if raw, err := sb.readFileLocked("/etc/systemd/system/" + name); err == nil {
			fmt.Fprint(c.stdout, raw)
		} else {
			fmt.Fprintf(c.stderr, "No files found for %s.\n", name)
			c.exit = 1
		}
	}
}

func (sb *Sandbox) cmdJournalctl(c *cmdCtx, args []string) {
	unitFilter := ""
	limit := 50
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-u":
			if i+1 < len(args) {
				unitFilter = args[i+1]
				i++
			}
		case "-n":
			if i+1 < len(args) {
				if n, err := strconv.Atoi(args[i+1]); err == nil {
					limit = n
				}
				i++
			}
		}
	}
	var out []JournalEntry
	for _, j := range sb.state.Journal {
		if unitFilter != "" && !strings.Contains(j.Unit, strings.TrimSuffix(unitFilter, ".service")) {
			continue
		}
		out = append(out, j)
	}
	if len(out) > limit {
		out = out[len(out)-limit:]
	}
	for _, j := range out {
		fmt.Fprintf(c.stdout, "%s %s %s: %s\n", j.Time, sb.state.Hostname, j.Unit, j.Message)
	}
}

func (sb *Sandbox) cmdCrontab(c *cmdCtx, args []string) {
	target := c.session.User
	list, remove := false, false
	file := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-u":
			if i+1 < len(args) {
				target = args[i+1]
				i++
			}
		case "-l":
			list = true
		case "-r":
			remove = true
		case "-e":
			fmt.Fprintln(c.stdout, "Tip: pipe a file with 'crontab <file>' or edit /etc/cron.d/<job> with nano.")
			return
		default:
			if !strings.HasPrefix(args[i], "-") {
				file = args[i]
			}
		}
	}
	if list {
		entries := sb.state.Crontabs[target]
		if len(entries) == 0 {
			fmt.Fprintf(c.stderr, "no crontab for %s\n", target)
			c.exit = 1
			return
		}
		fmt.Fprintln(c.stdout, strings.Join(entries, "\n"))
		return
	}
	if remove {
		delete(sb.state.Crontabs, target)
		return
	}
	if file != "" {
		if file == "-" {
			sb.setCrontabLocked(target, c.stdin)
			return
		}
		data, err := sb.readFileLocked(c.session.resolveVPath(file))
		if err != nil {
			fmt.Fprintf(c.stderr, "crontab: %s\n", err)
			c.exit = 1
			return
		}
		sb.setCrontabLocked(target, data)
		return
	}
	if c.stdin != "" {
		sb.setCrontabLocked(target, c.stdin)
	}
}

func (sb *Sandbox) setCrontabLocked(user, content string) {
	var lines []string
	for _, ln := range strings.Split(content, "\n") {
		t := strings.TrimSpace(ln)
		if t != "" {
			lines = append(lines, t)
		}
	}
	sb.state.Crontabs[user] = lines
	_ = sb.writeFileRawLocked("/var/spool/cron/crontabs/"+user, strings.Join(lines, "\n")+"\n", 0, 0, 0o600)
}

func (sb *Sandbox) cmdSysctl(c *cmdCtx, args []string) {
	if len(args) == 0 || (len(args) == 1 && args[0] == "-a") {
		var keys []string
		for k := range sb.state.Sysctl {
			keys = append(keys, k)
		}
		sort.Strings(keys)
		for _, k := range keys {
			fmt.Fprintf(c.stdout, "%s = %s\n", k, sb.state.Sysctl[k])
		}
		return
	}
	if args[0] == "-p" {
		file := "/etc/sysctl.conf"
		if len(args) > 1 {
			file = c.session.resolveVPath(args[1])
		}
		data, err := sb.readFileLocked(file)
		if err != nil {
			fmt.Fprintf(c.stderr, "sysctl: %s\n", err)
			c.exit = 1
			return
		}
		for _, ln := range strings.Split(data, "\n") {
			t := strings.TrimSpace(ln)
			if t == "" || strings.HasPrefix(t, "#") {
				continue
			}
			parts := strings.SplitN(t, "=", 2)
			if len(parts) == 2 {
				k, v := strings.TrimSpace(parts[0]), strings.TrimSpace(parts[1])
				sb.state.Sysctl[k] = v
				fmt.Fprintf(c.stdout, "%s = %s\n", k, v)
			}
		}
		return
	}
	for _, a := range args {
		if a == "-w" || a == "-n" {
			continue
		}
		if strings.Contains(a, "=") {
			if !sb.requireRoot(c, "sysctl") {
				return
			}
			parts := strings.SplitN(a, "=", 2)
			sb.state.Sysctl[strings.TrimSpace(parts[0])] = strings.TrimSpace(parts[1])
			fmt.Fprintf(c.stdout, "%s = %s\n", strings.TrimSpace(parts[0]), strings.TrimSpace(parts[1]))
		} else if v, ok := sb.state.Sysctl[a]; ok {
			fmt.Fprintf(c.stdout, "%s = %s\n", a, v)
		}
	}
}

func (sb *Sandbox) cmdHostname(c *cmdCtx, args []string) {
	if len(args) == 0 || args[0] == "-f" {
		fmt.Fprintln(c.stdout, sb.state.Hostname)
		return
	}
	if args[0] == "-I" {
		var ips []string
		for _, iface := range sb.state.Interfaces {
			if iface.Name != "lo" {
				ips = append(ips, iface.IP)
			}
		}
		fmt.Fprintln(c.stdout, strings.Join(ips, " "))
		return
	}
	if !sb.requireRoot(c, "hostname") {
		return
	}
	sb.state.Hostname = args[0]
	c.session.Hostname = args[0]
	_ = sb.writeFileRawLocked("/etc/hostname", args[0]+"\n", 0, 0, 0o644)
}

func (sb *Sandbox) cmdHostnamectl(c *cmdCtx, args []string) {
	if len(args) >= 2 && args[0] == "set-hostname" {
		if !sb.requireRoot(c, "hostnamectl") {
			return
		}
		sb.state.Hostname = args[1]
		c.session.Hostname = args[1]
		_ = sb.writeFileRawLocked("/etc/hostname", args[1]+"\n", 0, 0, 0o644)
		return
	}
	fmt.Fprintf(c.stdout, " Static hostname: %s\n       Icon name: computer-vm\n         Chassis: vm\nOperating System: %s\n          Kernel: Linux %s\n    Architecture: x86-64\n",
		sb.state.Hostname, sb.state.Distro, sb.state.Kernel)
}

func (sb *Sandbox) cmdTimedatectl(c *cmdCtx, args []string) {
	if len(args) >= 2 && args[0] == "set-timezone" {
		if !sb.requireRoot(c, "timedatectl") {
			return
		}
		sb.state.Timezone = args[1]
		return
	}
	fmt.Fprintf(c.stdout, "               Local time: %s %s\n           Universal time: %s UTC\n                Time zone: %s\nSystem clock synchronized: yes\n              NTP service: active\n",
		time.Now().Format("Mon 2006-01-02 15:04:05"), sb.state.Timezone, time.Now().UTC().Format("Mon 2006-01-02 15:04:05"), sb.state.Timezone)
}

// Storage & LVM commands
func mockUUID(seed string) string {
	h := sha256.Sum256([]byte(seed))
	s := hex.EncodeToString(h[:16])
	return fmt.Sprintf("%s-%s-%s-%s-%s", s[0:8], s[8:12], s[12:16], s[16:20], s[20:32])
}

func (sb *Sandbox) cmdLSBLK(c *cmdCtx, args []string) {
	fmt.Fprintln(c.stdout, "NAME   SIZE TYPE FSTYPE UUID                                 MOUNTPOINT")
	for _, d := range sb.state.Disks {
		fmt.Fprintf(c.stdout, "%-6s %4s %-4s %-6s %-36s %s\n", d.Name, d.Size, d.Type, d.FSType, d.UUID, d.Mount)
	}
	for _, lv := range sb.state.LVs {
		fmt.Fprintf(c.stdout, "%-6s %3dG %-4s %-6s %-36s %s\n", lv.VG+"-"+lv.Name, lv.SizeGB, "lvm", lv.FSType, lv.UUID, lv.Mount)
	}
}

func (sb *Sandbox) cmdBlkid(c *cmdCtx, _ []string) {
	for _, d := range sb.state.Disks {
		if d.UUID != "" {
			fmt.Fprintf(c.stdout, "/dev/%s: UUID=\"%s\" TYPE=\"%s\"\n", d.Name, d.UUID, d.FSType)
		}
	}
	for _, lv := range sb.state.LVs {
		if lv.UUID != "" {
			fmt.Fprintf(c.stdout, "%s: UUID=\"%s\" TYPE=\"%s\"\n", lv.Path, lv.UUID, lv.FSType)
		}
	}
}

func (sb *Sandbox) cmdPVCreate(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "pvcreate") {
		return
	}
	for _, dev := range args {
		if strings.HasPrefix(dev, "-") {
			continue
		}
		name := strings.TrimPrefix(dev, "/dev/")
		sz := 20
		for _, d := range sb.state.Disks {
			if d.Name == name {
				sz = d.SizeGB
			}
		}
		sb.state.PVs[dev] = &PV{Name: dev, SizeGB: sz, FreeGB: sz}
		fmt.Fprintf(c.stdout, "  Physical volume \"%s\" successfully created.\n", dev)
	}
}

func (sb *Sandbox) cmdPVS(c *cmdCtx, _ []string) {
	fmt.Fprintln(c.stdout, "  PV         VG         Fmt  Attr PSize   PFree")
	for _, pv := range sb.state.PVs {
		fmt.Fprintf(c.stdout, "  %-10s %-10s lvm2 a--  %5dG  %5dG\n", pv.Name, pv.VG, pv.SizeGB, pv.FreeGB)
	}
}

func (sb *Sandbox) cmdVGCreate(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "vgcreate") || len(args) < 2 {
		return
	}
	vgName := args[0]
	total := 0
	var pvs []string
	for _, dev := range args[1:] {
		pv, ok := sb.state.PVs[dev]
		if !ok {
			pv = &PV{Name: dev, SizeGB: 20, FreeGB: 20}
			sb.state.PVs[dev] = pv
		}
		pv.VG = vgName
		total += pv.SizeGB
		pvs = append(pvs, dev)
	}
	sb.state.VGs[vgName] = &VG{Name: vgName, PVs: pvs, SizeGB: total, FreeGB: total}
	fmt.Fprintf(c.stdout, "  Volume group \"%s\" successfully created\n", vgName)
}

func (sb *Sandbox) cmdVGExtend(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "vgextend") || len(args) < 2 {
		return
	}
	vg, ok := sb.state.VGs[args[0]]
	if !ok {
		fmt.Fprintf(c.stderr, "  Volume group \"%s\" not found\n", args[0])
		c.exit = 5
		return
	}
	for _, dev := range args[1:] {
		pv, ok := sb.state.PVs[dev]
		if !ok {
			pv = &PV{Name: dev, SizeGB: 20, FreeGB: 20}
			sb.state.PVs[dev] = pv
		}
		pv.VG = vg.Name
		vg.PVs = append(vg.PVs, dev)
		vg.SizeGB += pv.SizeGB
		vg.FreeGB += pv.SizeGB
	}
	fmt.Fprintf(c.stdout, "  Volume group \"%s\" successfully extended\n", vg.Name)
}

func (sb *Sandbox) cmdVGS(c *cmdCtx, _ []string) {
	fmt.Fprintln(c.stdout, "  VG         #PV #LV #SN Attr   VSize   VFree")
	for _, vg := range sb.state.VGs {
		lvCnt := 0
		for _, lv := range sb.state.LVs {
			if lv.VG == vg.Name {
				lvCnt++
			}
		}
		fmt.Fprintf(c.stdout, "  %-10s %3d %3d   0 wz--n- %5dG  %5dG\n", vg.Name, len(vg.PVs), lvCnt, vg.SizeGB, vg.FreeGB)
	}
}

func (sb *Sandbox) cmdLVCreate(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "lvcreate") {
		return
	}
	name := ""
	sizeGB := 0
	pctFree := false
	vgName := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-n":
			if i+1 < len(args) {
				name = args[i+1]
				i++
			}
		case "-L":
			if i+1 < len(args) {
				sizeGB = parseSizeGB(args[i+1])
				i++
			}
		case "-l":
			if i+1 < len(args) {
				if strings.Contains(args[i+1], "FREE") {
					pctFree = true
				}
				i++
			}
		default:
			if !strings.HasPrefix(args[i], "-") {
				vgName = args[i]
			}
		}
	}
	vg, ok := sb.state.VGs[vgName]
	if !ok {
		fmt.Fprintf(c.stderr, "  Volume group \"%s\" not found\n", vgName)
		c.exit = 5
		return
	}
	if pctFree {
		sizeGB = vg.FreeGB
	}
	if sizeGB <= 0 || sizeGB > vg.FreeGB {
		fmt.Fprintf(c.stderr, "  Insufficient free space in volume group \"%s\" (%dG free)\n", vgName, vg.FreeGB)
		c.exit = 5
		return
	}
	if name == "" {
		name = "lvol0"
	}
	p := fmt.Sprintf("/dev/%s/%s", vgName, name)
	vg.FreeGB -= sizeGB
	sb.state.LVs[p] = &LV{Name: name, VG: vgName, Path: p, SizeGB: sizeGB}
	fmt.Fprintf(c.stdout, "  Logical volume \"%s\" created.\n", name)
}

func (sb *Sandbox) cmdLVExtend(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "lvextend") {
		return
	}
	addGB := 0
	target := ""
	for i := 0; i < len(args); i++ {
		switch args[i] {
		case "-L":
			if i+1 < len(args) {
				addGB = parseSizeGB(args[i+1])
				i++
			}
		case "-r", "--resizefs":
		default:
			if !strings.HasPrefix(args[i], "-") {
				target = args[i]
			}
		}
	}
	lv, ok := sb.state.LVs[target]
	if !ok {
		fmt.Fprintf(c.stderr, "  Logical volume %s not found.\n", target)
		c.exit = 5
		return
	}
	vg := sb.state.VGs[lv.VG]
	if vg == nil || addGB > vg.FreeGB {
		fmt.Fprintln(c.stderr, "  Insufficient free space.")
		c.exit = 5
		return
	}
	lv.SizeGB += addGB
	vg.FreeGB -= addGB
	for _, m := range sb.state.Mounts {
		if m.Source == lv.Path {
			m.SizeGB = lv.SizeGB
		}
	}
	fmt.Fprintf(c.stdout, "  Size of logical volume %s/%s changed to %d.00 GiB.\n", lv.VG, lv.Name, lv.SizeGB)
}

func (sb *Sandbox) cmdLVS(c *cmdCtx, _ []string) {
	fmt.Fprintln(c.stdout, "  LV         VG         Attr       LSize")
	for _, lv := range sb.state.LVs {
		fmt.Fprintf(c.stdout, "  %-10s %-10s -wi-ao---- %4dG\n", lv.Name, lv.VG, lv.SizeGB)
	}
}

func parseSizeGB(s string) int {
	s = strings.TrimPrefix(strings.ToUpper(s), "+")
	s = strings.TrimSuffix(strings.TrimSuffix(s, "G"), "GB")
	s = strings.TrimSuffix(s, "I")
	n, _ := strconv.Atoi(s)
	return n
}

func (sb *Sandbox) cmdMkfs(c *cmdCtx, args []string, fsType string) {
	if !sb.requireRoot(c, "mkfs."+fsType) {
		return
	}
	var dev string
	for _, a := range args {
		if !strings.HasPrefix(a, "-") {
			dev = a
		}
	}
	if dev == "" {
		return
	}
	uuid := mockUUID(dev + fsType)
	if lv, ok := sb.state.LVs[dev]; ok {
		lv.FSType = fsType
		lv.UUID = uuid
	}
	name := strings.TrimPrefix(dev, "/dev/")
	for _, d := range sb.state.Disks {
		if d.Name == name {
			d.FSType = fsType
			d.UUID = uuid
		}
	}
	fmt.Fprintf(c.stdout, "mke2fs: Creating %s filesystem on %s (UUID=%s)\ndone\n", fsType, dev, uuid)
}

func (sb *Sandbox) cmdMount(c *cmdCtx, args []string) {
	if len(args) == 0 {
		for _, m := range sb.state.Mounts {
			fmt.Fprintf(c.stdout, "%s on %s type %s (%s)\n", m.Source, m.Target, m.FSType, m.Options)
		}
		return
	}
	if !sb.requireRoot(c, "mount") {
		return
	}
	if args[0] == "-a" {
		if fstab, err := sb.readFileLocked("/etc/fstab"); err == nil {
			for _, ln := range strings.Split(fstab, "\n") {
				t := strings.TrimSpace(ln)
				if t == "" || strings.HasPrefix(t, "#") {
					continue
				}
				f := strings.Fields(t)
				if len(f) >= 3 && f[1] != "swap" {
					sb.addMountLocked(f[0], f[1], f[2])
				}
			}
		}
		return
	}
	if len(args) >= 2 {
		src, dst := args[0], c.session.resolveVPath(args[1])
		fsType := "ext4"
		if lv, ok := sb.state.LVs[src]; ok && lv.FSType != "" {
			fsType = lv.FSType
		}
		sb.addMountLocked(src, dst, fsType)
	}
}

func (sb *Sandbox) addMountLocked(src, dst, fsType string) {
	_ = sb.mkdirAllLocked(dst, 0, 0, 0o755)
	sz := 10
	if lv, ok := sb.state.LVs[src]; ok {
		sz = lv.SizeGB
		lv.Mount = dst
	}
	for _, m := range sb.state.Mounts {
		if m.Target == dst {
			m.Source = src
			m.FSType = fsType
			m.SizeGB = sz
			return
		}
	}
	sb.state.Mounts = append(sb.state.Mounts, &Mount{Source: src, Target: dst, FSType: fsType, Options: "rw,relatime", SizeGB: sz, UsedGB: 0})
}

func (sb *Sandbox) cmdUMount(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "umount") || len(args) == 0 {
		return
	}
	target := args[len(args)-1]
	var keep []*Mount
	for _, m := range sb.state.Mounts {
		if m.Target == target || m.Source == target {
			continue
		}
		keep = append(keep, m)
	}
	sb.state.Mounts = keep
}

func (sb *Sandbox) cmdMkswap(c *cmdCtx, args []string) {
	if !sb.requireRoot(c, "mkswap") || len(args) == 0 {
		return
	}
	fmt.Fprintf(c.stdout, "Setting up swapspace version 1 on %s, UUID=%s\n", args[0], mockUUID("swap"+args[0]))
}

func (sb *Sandbox) cmdSwapon(c *cmdCtx, args []string) {
	if len(args) == 0 || args[0] == "-s" || args[0] == "--show" {
		fmt.Fprintln(c.stdout, "NAME      TYPE SIZE USED PRIO")
		for _, sw := range sb.state.Swap {
			fmt.Fprintf(c.stdout, "%-9s file 1G   0B   -2\n", sw)
		}
		return
	}
	if !sb.requireRoot(c, "swapon") {
		return
	}
	if args[0] == "-a" {
		return
	}
	for _, a := range args {
		if !strings.HasPrefix(a, "-") && !sliceContains(sb.state.Swap, a) {
			sb.state.Swap = append(sb.state.Swap, a)
		}
	}
}

func (sb *Sandbox) cmdLSOF(c *cmdCtx, args []string) {
	fmt.Fprintln(c.stdout, "COMMAND   PID     USER   FD   TYPE DEVICE SIZE/OFF NODE NAME")
	for _, p := range sb.state.Processes {
		if p.Port > 0 {
			cmd := strings.Fields(p.Command)[0]
			fmt.Fprintf(c.stdout, "%-9s %5d %-8s 6u   IPv4 12345  0t0      TCP *:%d (LISTEN)\n", path.Base(cmd), p.PID, p.User, p.Port)
		}
	}
}
