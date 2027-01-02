package linuxsim

import (
	"fmt"
	"sort"
	"strings"
	"time"
)

func (sb *Sandbox) cmdIP(c *cmdCtx, args []string) {
	if len(args) == 0 {
		args = []string{"addr"}
	}
	sub := args[0]
	if strings.HasPrefix(sub, "a") || sub == "link" {
		for i, iface := range sb.state.Interfaces {
			fmt.Fprintf(c.stdout, "%d: %s: <BROADCAST,MULTICAST,%s> mtu %d state %s\n    link/ether %s\n    inet %s/%s brd 10.20.30.255 scope global %s\n",
				i+1, iface.Name, iface.State, iface.MTU, iface.State, iface.MAC, iface.IP, iface.CIDR, iface.Name)
		}
		return
	}
	if strings.HasPrefix(sub, "r") {
		for _, r := range sb.state.Routes {
			fmt.Fprintln(c.stdout, r)
		}
		return
	}
	if strings.HasPrefix(sub, "n") {
		fmt.Fprintln(c.stdout, "10.20.30.1 dev eth0 lladdr 52:54:00:aa:bb:cc REACHABLE")
		fmt.Fprintln(c.stdout, "10.20.30.25 dev eth0 lladdr 52:54:00:11:22:33 REACHABLE")
	}
}

func (sb *Sandbox) cmdSS(c *cmdCtx, _ []string) {
	fmt.Fprintln(c.stdout, "Netid State  Recv-Q Send-Q Local Address:Port Peer Address:Port Process")
	for _, p := range sb.state.Processes {
		if p.Port > 0 {
			proto := p.Proto
			if proto == "" {
				proto = "tcp"
			}
			fmt.Fprintf(c.stdout, "%-5s LISTEN 0      128    0.0.0.0:%-5d      0.0.0.0:*          users:((\"%s\",pid=%d))\n",
				proto, p.Port, strings.Fields(p.Command)[0], p.PID)
		}
	}
}

func (sb *Sandbox) cmdPing(c *cmdCtx, args []string) {
	target := ""
	for _, a := range args {
		if !strings.HasPrefix(a, "-") && a != "1" && a != "2" && a != "3" && a != "4" {
			target = a
		}
	}
	if target == "" {
		fmt.Fprintln(c.stderr, "ping: usage error: Destination address required")
		c.exit = 1
		return
	}
	ip := sb.state.DNSRecords[target]
	if ip == "" {
		ip = target
	}
	fmt.Fprintf(c.stdout, "PING %s (%s) 56(84) bytes of data.\n64 bytes from %s: icmp_seq=1 ttl=64 time=0.42 ms\n64 bytes from %s: icmp_seq=2 ttl=64 time=0.38 ms\n--- %s ping statistics ---\n2 packets transmitted, 2 received, 0%% packet loss\n", target, ip, ip, ip, target)
}

func (sb *Sandbox) cmdDig(c *cmdCtx, args []string) {
	short := false
	host := ""
	for _, a := range args {
		if a == "+short" {
			short = true
		} else if !strings.HasPrefix(a, "@") && !strings.HasPrefix(a, "-") && !strings.HasPrefix(a, "+") {
			host = a
		}
	}
	if host == "" {
		host = sb.state.Hostname
	}
	ip := sb.state.DNSRecords[host]
	if ip == "" {
		if !short {
			fmt.Fprintf(c.stdout, ";; ->>HEADER<<- opcode: QUERY, status: NXDOMAIN\n")
		}
		return
	}
	if short {
		fmt.Fprintln(c.stdout, ip)
		return
	}
	fmt.Fprintf(c.stdout, ";; QUESTION SECTION:\n;%s.\t\t\tIN\tA\n\n;; ANSWER SECTION:\n%s.\t\t300\tIN\tA\t%s\n", host, host, ip)
}

func (sb *Sandbox) cmdCurl(c *cmdCtx, args []string) {
	headOnly := false
	writeOut := ""
	outFile := ""
	url := ""
	for i := 0; i < len(args); i++ {
		a := args[i]
		switch {
		case a == "-w" || a == "--write-out":
			if i+1 < len(args) {
				writeOut = args[i+1]
				i++
			}
		case strings.HasPrefix(a, "-w="):
			writeOut = strings.TrimPrefix(a, "-w=")
		case a == "-o" || a == "--output":
			if i+1 < len(args) {
				outFile = args[i+1]
				i++
			}
		case strings.HasPrefix(a, "-o="):
			outFile = strings.TrimPrefix(a, "-o=")
		case strings.HasPrefix(a, "-"):
			if strings.Contains(a, "I") {
				headOnly = true
			}
		case strings.HasPrefix(a, "http://") || strings.HasPrefix(a, "https://") || url == "":
			url = a
		}
	}
	if url == "" {
		fmt.Fprintln(c.stderr, "curl: no URL specified!")
		c.exit = 2
		return
	}
	status := 0
	body := ""
	if ep, ok := sb.state.HTTPEndpoints[url]; ok {
		status = ep.Status
		body = ep.Body
	} else if strings.Contains(url, "localhost") || strings.Contains(url, "127.0.0.1") {
		status = 200
		body = "<h1>Welcome to nginx!</h1>\n"
	} else {
		if writeOut != "" {
			fmt.Fprint(c.stdout, strings.ReplaceAll(writeOut, "%{http_code}", "000"))
		}
		fmt.Fprintf(c.stderr, "curl: (6) Could not resolve host (offline sandbox): %s\n", url)
		c.exit = 6
		return
	}
	if outFile == "" {
		if headOnly {
			fmt.Fprintf(c.stdout, "HTTP/1.1 %d OK\nServer: nginx/1.24.0\nContent-Type: text/html\n", status)
		} else {
			c.stdout.WriteString(body)
		}
	}
	if writeOut != "" {
		fmt.Fprint(c.stdout, strings.ReplaceAll(writeOut, "%{http_code}", fmt.Sprintf("%d", status)))
	}
}

func (sb *Sandbox) cmdUFW(c *cmdCtx, args []string) {
	if len(args) == 0 {
		args = []string{"status"}
	}
	switch args[0] {
	case "status":
		if !sb.state.UFWEnabled {
			fmt.Fprintln(c.stdout, "Status: inactive")
			return
		}
		numbered := len(args) > 1 && args[1] == "numbered"
		fmt.Fprintln(c.stdout, "Status: active")
		if len(args) > 1 && args[1] == "verbose" {
			fmt.Fprintf(c.stdout, "Default: %s (incoming), allow (outgoing), disabled (routed)\n", sb.state.UFWDefault)
		}
		fmt.Fprintln(c.stdout, "\nTo                         Action      From")
		fmt.Fprintln(c.stdout, "--                         ------      ----")
		for i, r := range sb.state.UFWRules {
			if numbered {
				fmt.Fprintf(c.stdout, "[%2d] %-22s %-11s %s\n", i+1, r.To, r.Action, r.From)
			} else {
				fmt.Fprintf(c.stdout, "%-26s %-11s %s\n", r.To, r.Action, r.From)
			}
		}
	case "enable":
		if !sb.requireRoot(c, "ufw") {
			return
		}
		sb.state.UFWEnabled = true
		fmt.Fprintln(c.stdout, "Firewall is active and enabled on system startup")
	case "disable":
		if !sb.requireRoot(c, "ufw") {
			return
		}
		sb.state.UFWEnabled = false
		fmt.Fprintln(c.stdout, "Firewall stopped and disabled on system startup")
	case "default":
		if !sb.requireRoot(c, "ufw") || len(args) < 2 {
			return
		}
		sb.state.UFWDefault = args[1]
		fmt.Fprintf(c.stdout, "Default incoming policy changed to '%s'\n", args[1])
	case "allow", "deny":
		if !sb.requireRoot(c, "ufw") || len(args) < 2 {
			return
		}
		action := strings.ToUpper(args[0]) + " IN"
		to := "Anywhere"
		if args[1] != "from" && args[1] != "port" && args[1] != "proto" {
			to = args[1]
		}
		from := "Anywhere"
		for i := 1; i < len(args); i++ {
			if args[i] == "from" && i+1 < len(args) {
				from = args[i+1]
			}
			if args[i] == "port" && i+1 < len(args) {
				to = args[i+1]
			}
			if args[i] == "proto" && i+1 < len(args) {
				to = to + "/" + args[i+1]
			}
		}
		sb.state.UFWRules = append(sb.state.UFWRules, UFWRule{
			Num: len(sb.state.UFWRules) + 1, To: to, Action: action, From: from,
		})
		fmt.Fprintln(c.stdout, "Rule added")
	case "delete":
		if !sb.requireRoot(c, "ufw") || len(args) < 2 {
			return
		}
		target := strings.Join(args[1:], " ")
		var keep []UFWRule
		for _, r := range sb.state.UFWRules {
			if strings.Contains(target, r.To) {
				continue
			}
			keep = append(keep, r)
		}
		sb.state.UFWRules = keep
		fmt.Fprintln(c.stdout, "Rule deleted")
	case "reset":
		if !sb.requireRoot(c, "ufw") {
			return
		}
		sb.state.UFWRules = nil
		sb.state.UFWEnabled = false
	}
}

func (sb *Sandbox) cmdIPTables(c *cmdCtx, args []string) {
	if len(args) == 0 || args[0] == "-L" || args[0] == "-S" {
		for _, r := range sb.state.IPTables {
			fmt.Fprintln(c.stdout, r)
		}
		return
	}
	if !sb.requireRoot(c, "iptables") {
		return
	}
	if args[0] == "-F" {
		sb.state.IPTables = nil
		return
	}
	sb.state.IPTables = append(sb.state.IPTables, strings.Join(args, " "))
}

func (sb *Sandbox) cmdFirewallCmd(c *cmdCtx, args []string) {
	for _, a := range args {
		switch {
		case a == "--state":
			fmt.Fprintln(c.stdout, "running")
			return
		case a == "--list-all":
			fmt.Fprintf(c.stdout, "public (active)\n  services: %s\n", strings.Join(sb.state.FirewallD, " "))
			return
		case strings.HasPrefix(a, "--add-port="):
			sb.state.FirewallD = append(sb.state.FirewallD, strings.TrimPrefix(a, "--add-port="))
			fmt.Fprintln(c.stdout, "success")
			return
		case strings.HasPrefix(a, "--add-service="):
			sb.state.FirewallD = append(sb.state.FirewallD, strings.TrimPrefix(a, "--add-service="))
			fmt.Fprintln(c.stdout, "success")
			return
		case strings.HasPrefix(a, "--remove-port=") || strings.HasPrefix(a, "--remove-service="):
			v := strings.SplitN(a, "=", 2)[1]
			sb.state.FirewallD = removeFromSlice(sb.state.FirewallD, v)
			fmt.Fprintln(c.stdout, "success")
			return
		case a == "--reload":
			fmt.Fprintln(c.stdout, "success")
			return
		}
	}
}

func (sb *Sandbox) cmdNginx(c *cmdCtx, args []string) {
	if len(args) == 0 || args[0] == "-h" || args[0] == "--help" {
		fmt.Fprintln(c.stdout, "Usage: nginx [-h] [-v] [-V] [-t] [-T] [-s reload|stop]")
		return
	}
	if args[0] == "-v" || args[0] == "-V" {
		fmt.Fprintln(c.stderr, "nginx version: nginx/1.24.0 (Ubuntu)")
		return
	}
	if args[0] == "-t" || args[0] == "-T" {
		conf, _ := sb.readFileLocked("/etc/nginx/nginx.conf")
		if strings.Count(conf, "{") != strings.Count(conf, "}") {
			fmt.Fprintln(c.stderr, "nginx: [emerg] unexpected end of file, expecting \"}\" in /etc/nginx/nginx.conf")
			c.exit = 1
			return
		}
		bad := false
		for _, dir := range []string{"/etc/nginx/sites-enabled", "/etc/nginx/sites-available"} {
			names, err := sb.listDirLocked(dir)
			if err != nil {
				continue
			}
			for _, n := range names {
				fp := dir + "/" + n
				raw, _ := sb.readFileLocked(fp)
				if strings.Count(raw, "{") != strings.Count(raw, "}") {
					fmt.Fprintf(c.stderr, "nginx: [emerg] unmatched brace in %s\n", fp)
					bad = true
				}
				if strings.Contains(raw, "BROKEN_DIRECTIVE") || strings.Contains(raw, "server_name_typo") ||
					strings.Contains(raw, "LEGACY_DRIFT_") || strings.Contains(raw, "deprecated_mw_val") ||
					strings.Contains(raw, "old_invalid_host") {
					fmt.Fprintf(c.stderr, "nginx: [emerg] invalid/drifted directive in %s\n", fp)
					bad = true
				}
				if args[0] == "-T" {
					fmt.Fprintf(c.stdout, "# configuration file %s:\n%s\n", fp, raw)
				}
			}
		}
		if bad {
			c.exit = 1
			return
		}
		fmt.Fprintln(c.stderr, "nginx: the configuration file /etc/nginx/nginx.conf syntax is ok\nnginx: configuration file /etc/nginx/nginx.conf test is successful")
		return
	}
	if len(args) >= 2 && args[0] == "-s" && args[1] == "reload" {
		if !sb.requireRoot(c, "nginx") {
			return
		}
		sb.addJournalLocked("nginx.service", "info", "Reloaded A high performance web server and a reverse proxy server.")
		fmt.Fprintln(c.stdout, "nginx reloaded")
	}
}

func (sb *Sandbox) cmdApt(c *cmdCtx, args []string) {
	if len(args) == 0 {
		return
	}
	switch args[0] {
	case "update":
		fmt.Fprintln(c.stdout, "Hit:1 http://archive.ubuntu.com/ubuntu noble InRelease\nReading package lists... Done")
	case "upgrade":
		fmt.Fprintln(c.stdout, "0 upgraded, 0 newly installed, 0 to remove.")
	case "install":
		if !sb.requireRoot(c, "apt") {
			return
		}
		for _, pkg := range args[1:] {
			if strings.HasPrefix(pkg, "-") {
				continue
			}
			if p, ok := sb.state.Packages[pkg]; ok {
				p.Installed = true
			} else {
				sb.state.Packages[pkg] = &Package{Name: pkg, Version: "1.0.0-1", Arch: "amd64", Installed: true, Description: "Installed package"}
			}
			fmt.Fprintf(c.stdout, "Setting up %s ...\n", pkg)
		}
	case "remove", "purge":
		if !sb.requireRoot(c, "apt") {
			return
		}
		for _, pkg := range args[1:] {
			if strings.HasPrefix(pkg, "-") {
				continue
			}
			if p, ok := sb.state.Packages[pkg]; ok {
				p.Installed = false
				fmt.Fprintf(c.stdout, "Removing %s ...\n", pkg)
			}
		}
	case "list":
		var names []string
		for k := range sb.state.Packages {
			names = append(names, k)
		}
		sort.Strings(names)
		for _, k := range names {
			p := sb.state.Packages[k]
			if p.Installed {
				fmt.Fprintf(c.stdout, "%s/noble %s %s [installed]\n", p.Name, p.Version, p.Arch)
			}
		}
	case "search":
		q := ""
		if len(args) > 1 {
			q = args[1]
		}
		for _, p := range sb.state.Packages {
			if q == "" || strings.Contains(p.Name, q) || strings.Contains(p.Description, q) {
				fmt.Fprintf(c.stdout, "%s - %s\n", p.Name, p.Description)
			}
		}
	}
}

func (sb *Sandbox) cmdDocker(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintln(c.stdout, "Usage: docker [ps|images|run|start|stop|rm|logs|inspect|exec]")
		return
	}
	switch args[0] {
	case "ps":
		all := len(args) > 1 && strings.Contains(args[1], "a")
		fmt.Fprintln(c.stdout, "CONTAINER ID   IMAGE                      COMMAND                  STATUS              PORTS                      NAMES")
		var names []string
		for k := range sb.state.Containers {
			names = append(names, k)
		}
		sort.Strings(names)
		for _, k := range names {
			ct := sb.state.Containers[k]
			if !all && !ct.Running {
				continue
			}
			fmt.Fprintf(c.stdout, "%-14s %-26s %-24s %-19s %-26s %s\n", ct.ID, ct.Image, ct.Command, ct.Status, ct.Ports, ct.Name)
		}
	case "images":
		fmt.Fprintln(c.stdout, "REPOSITORY:TAG")
		for _, img := range sb.state.Images {
			fmt.Fprintln(c.stdout, img)
		}
	case "run":
		name := ""
		ports := ""
		img := ""
		for i := 1; i < len(args); i++ {
			switch args[i] {
			case "--name":
				if i+1 < len(args) {
					name = args[i+1]
					i++
				}
			case "-p":
				if i+1 < len(args) {
					ports = args[i+1]
					i++
				}
			case "-e", "-v":
				i++
			case "-d", "--rm", "-it", "-i", "-t":
			default:
				if !strings.HasPrefix(args[i], "-") && img == "" {
					img = args[i]
				}
			}
		}
		if img == "" {
			fmt.Fprintln(c.stderr, "docker: 'run' requires an image")
			c.exit = 1
			return
		}
		if name == "" {
			name = "ctr-" + mockUUID(img+time.Now().String())[:6]
		}
		id := mockUUID(name)[:12]
		sb.state.Containers[name] = &Container{
			ID: id, Name: name, Image: img, Status: "Up 1 second", Running: true,
			Ports: ports, Command: "entrypoint", Logs: []string{"Container started."},
		}
		fmt.Fprintln(c.stdout, id)
	case "start":
		if len(args) >= 2 {
			if ct, ok := sb.state.Containers[args[1]]; ok {
				ct.Running = true
				ct.Status = "Up 1 second"
				fmt.Fprintln(c.stdout, args[1])
			}
		}
	case "stop":
		if len(args) >= 2 {
			if ct, ok := sb.state.Containers[args[1]]; ok {
				ct.Running = false
				ct.Status = "Exited (0) just now"
				fmt.Fprintln(c.stdout, args[1])
			}
		}
	case "rm":
		for _, n := range args[1:] {
			if !strings.HasPrefix(n, "-") {
				delete(sb.state.Containers, n)
				fmt.Fprintln(c.stdout, n)
			}
		}
	case "logs":
		if len(args) >= 2 {
			if ct, ok := sb.state.Containers[args[len(args)-1]]; ok {
				fmt.Fprintln(c.stdout, strings.Join(ct.Logs, "\n"))
			}
		}
	case "inspect":
		if len(args) >= 2 {
			if ct, ok := sb.state.Containers[args[len(args)-1]]; ok {
				fmt.Fprintf(c.stdout, "[{\"Id\":\"%s\",\"Name\":\"/%s\",\"Image\":\"%s\",\"State\":{\"Running\":%v}}]\n", ct.ID, ct.Name, ct.Image, ct.Running)
			}
		}
	}
}

func (sb *Sandbox) cmdGit(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintln(c.stdout, "usage: git <init|status|add|commit|log|branch|checkout>")
		return
	}
	repoPath := c.session.Cwd
	repo := sb.state.Repos[repoPath]
	switch args[0] {
	case "init":
		sb.state.Repos[repoPath] = &GitRepo{Path: repoPath, Branch: "main"}
		_ = sb.mkdirAllLocked(repoPath+"/.git", 0, 0, 0o755)
		fmt.Fprintf(c.stdout, "Initialized empty Git repository in %s/.git/\n", repoPath)
	case "status":
		if repo == nil {
			fmt.Fprintln(c.stderr, "fatal: not a git repository")
			c.exit = 128
			return
		}
		fmt.Fprintf(c.stdout, "On branch %s\n", repo.Branch)
		if len(repo.Staged) > 0 {
			fmt.Fprintf(c.stdout, "Changes to be committed:\n  %s\n", strings.Join(repo.Staged, "\n  "))
		} else {
			fmt.Fprintln(c.stdout, "nothing to commit, working tree clean")
		}
	case "add":
		if repo == nil {
			fmt.Fprintln(c.stderr, "fatal: not a git repository")
			c.exit = 128
			return
		}
		for _, f := range args[1:] {
			if !sliceContains(repo.Staged, f) {
				repo.Staged = append(repo.Staged, f)
			}
		}
	case "commit":
		if repo == nil {
			fmt.Fprintln(c.stderr, "fatal: not a git repository")
			c.exit = 128
			return
		}
		msg := "commit"
		for i := 1; i < len(args); i++ {
			if args[i] == "-m" && i+1 < len(args) {
				msg = args[i+1]
			}
		}
		h := mockUUID(msg + time.Now().String())[:7]
		repo.Commits = append([]GitCommit{{Hash: h, Message: msg, Author: c.session.User, Time: time.Now().Format(time.RFC3339)}}, repo.Commits...)
		repo.Staged = nil
		fmt.Fprintf(c.stdout, "[%s %s] %s\n", repo.Branch, h, msg)
	case "log":
		if repo == nil {
			fmt.Fprintln(c.stderr, "fatal: not a git repository")
			c.exit = 128
			return
		}
		for _, cm := range repo.Commits {
			fmt.Fprintf(c.stdout, "commit %s\nAuthor: %s\n\n    %s\n\n", cm.Hash, cm.Author, cm.Message)
		}
	case "branch":
		if repo == nil {
			return
		}
		if len(args) > 1 {
			fmt.Fprintf(c.stdout, "Created branch %s\n", args[1])
		} else {
			fmt.Fprintf(c.stdout, "* %s\n", repo.Branch)
		}
	case "checkout":
		if repo != nil && len(args) > 1 {
			br := args[len(args)-1]
			repo.Branch = br
			fmt.Fprintf(c.stdout, "Switched to branch '%s'\n", br)
		}
	}
}

func (sb *Sandbox) cmdOpenSSL(c *cmdCtx, args []string) {
	if len(args) > 0 && args[0] == "rand" {
		n := 16
		fmt.Fprintln(c.stdout, mockUUID(time.Now().String())[:n])
		return
	}
	if len(args) > 0 && args[0] == "x509" {
		fmt.Fprintln(c.stdout, "subject=CN = app.internal\nissuer=CN = linux-forge Root CA\nnotBefore=Dec  1 00:00:00 2026 GMT\nnotAfter=Dec  1 00:00:00 2027 GMT")
		return
	}
	if len(args) > 0 && args[0] == "req" {
		keyOut, certOut := "", ""
		for i := 1; i < len(args); i++ {
			if args[i] == "-keyout" && i+1 < len(args) {
				keyOut = c.session.resolveVPath(args[i+1])
			}
			if args[i] == "-out" && i+1 < len(args) {
				certOut = c.session.resolveVPath(args[i+1])
			}
		}
		if keyOut != "" {
			_ = sb.writeFileUserLocked(c.session, keyOut, "-----BEGIN PRIVATE KEY-----\nlinux-forge-tls-key\n-----END PRIVATE KEY-----\n", false)
			if m, ok := sb.state.Meta[keyOut]; ok {
				m.Mode = 0o600
			}
		}
		if certOut != "" {
			_ = sb.writeFileUserLocked(c.session, certOut, "-----BEGIN CERTIFICATE-----\nlinux-forge-tls-cert\n-----END CERTIFICATE-----\n", false)
		}
		fmt.Fprintln(c.stdout, "Generating a self-signed certificate... done.")
		return
	}
	fmt.Fprintln(c.stdout, "OpenSSL 3.0.13 (simulated TLS lab helper)")
}

func (sb *Sandbox) cmdMan(c *cmdCtx, args []string) {
	if len(args) == 0 {
		fmt.Fprintln(c.stdout, "Usage: man <command>  (try: ansible-playbook, terraform, kubectl, apachectl, nginx, useradd, chmod, chown, setfacl, systemctl, journalctl, ufw, lvm, crontab, find, grep, awk, sed, apt, dpkg, docker, sshd_config)")
		return
	}
	if page, ok := manPages[args[0]]; ok {
		fmt.Fprintln(c.stdout, page)
	} else {
		fmt.Fprintf(c.stdout, "No built-in manual entry for %s (run 'help' for supported commands).\n", args[0])
	}
}

func (sb *Sandbox) cmdHelp(c *cmdCtx, _ []string) {
	fmt.Fprintln(c.stdout, `linux-forge Isolated Root Linux Sandbox (Ubuntu 24.04 LTS)
──────────────────────────────────────────────────────────
Users & Root : whoami id su sudo useradd usermod userdel groupadd groupmod
               groupdel gpasswd passwd chage chpasswd visudo groups getent
               ssh-keygen ssh who last exit
Files & ACLs : ls cd pwd mkdir rmdir touch cp mv rm ln readlink stat cat
               head tail tee echo printf chmod chown chgrp umask setfacl
               getfacl chattr lsattr find which wc grep awk sed cut sort
               uniq tr tar md5sum sha256sum base64 du df nano vi
Sys & Systemd: ps top kill pkill pgrep renice systemctl journalctl crontab
               sysctl hostname hostnamectl timedatectl date uname free
               uptime nproc lscpu env export alias history logger dmesg
Storage/LVM  : lsblk blkid pvcreate pvs vgcreate vgextend vgs lvcreate
               lvextend lvs mkfs.ext4 mkfs.xfs mkswap swapon mount umount lsof
Net & Sec    : ip ss ping dig curl ufw iptables firewall-cmd nginx apachectl
               openssl certbot
DevOps & IaC : ansible ansible-playbook ansible-galaxy ansible-vault terraform
               kubectl helm docker apt apt-get dpkg git bash sh test [
Docs/Help    : man <cmd> (e.g. man ansible-playbook, man terraform, man kubectl)
               help clear`)
}

var manPages = map[string]string{
	"useradd":          "USERADD(8)\n  useradd -m -s /bin/bash -G sudo,docker -c \"DevOps\" alice\n  -m create home dir  -s shell  -g primary group  -G supp groups  -u uid  -r system user  -e expire YYYY-MM-DD",
	"usermod":          "USERMOD(8)\n  usermod -aG sudo alice   (always use -a with -G to append!)\n  -s change shell  -L lock  -U unlock  -l rename  -d home  -e expire",
	"chmod":            "CHMOD(1)\n  chmod 0640 file | chmod 4755 bin (SUID) | chmod 2770 dir (SGID) | chmod 1777 /shared (sticky)\n  Symbolic: chmod u+x,g+s,o-rwx target   -R recursive",
	"chown":            "CHOWN(1)\n  chown -R www-data:www-data /var/www/app   |   chown :devs /srv/shared",
	"setfacl":          "SETFACL(1)\n  setfacl -m u:alice:rwx file   |   setfacl -m g:qa:rx dir   |   setfacl -x u:alice file   |   setfacl -b file",
	"systemctl":        "SYSTEMCTL(1)\n  systemctl daemon-reload | start | stop | restart | reload | enable --now | disable | mask | unmask | status | is-active | is-enabled <unit>",
	"journalctl":       "JOURNALCTL(1)\n  journalctl -u nginx.service -n 20   (view recent logs for a unit)",
	"ufw":              "UFW(8)\n  ufw status numbered | ufw default deny incoming | ufw allow 22/tcp | ufw allow 443/tcp | ufw allow from 10.0.0.0/8 to any port 5432 | ufw enable",
	"lvm":              "LVM(8)\n  pvcreate /dev/sdb && vgcreate vg_data /dev/sdb && lvcreate -L 10G -n lv_app vg_data && mkfs.ext4 /dev/vg_data/lv_app && mount /dev/vg_data/lv_app /data",
	"crontab":          "CRONTAB(1)\n  Format: MIN HOUR DOM MON DOW COMMAND   (e.g. '*/5 * * * * /usr/local/bin/check.sh')\n  crontab -l | crontab -r | echo '0 3 * * * /backup.sh' | crontab -",
	"sshd_config":      "SSHD_CONFIG(5)\n  Hardening best practices in /etc/ssh/sshd_config:\n    PermitRootLogin no\n    PasswordAuthentication no\n    PubkeyAuthentication yes\n    MaxAuthTries 3\n    Port 2222\n    AllowUsers ops deploy",
	"ansible":          "ANSIBLE(1)\n  ansible all -i inventory.ini -m ping\n  ansible web -i inventory.ini -m setup\n  ansible all -m shell -a 'uptime'",
	"ansible-playbook": "ANSIBLE-PLAYBOOK(1)\n  ansible-playbook --syntax-check playbook.yml   # Validate YAML & hosts field\n  ansible-playbook --check playbook.yml          # Dry-run without mutating state\n  ansible-playbook playbook.yml                  # Execute tasks live (installs pkgs, updates services/users/files!)",
	"terraform":        "TERRAFORM(1)\n  terraform init       # Initialize backend & providers in cwd\n  terraform validate   # Validate .tf braces and detect drifted blocks\n  terraform plan       # Show actual resources from .tf files\n  terraform apply      # Create resources and write terraform.tfstate\n  terraform state list # List applied resources from terraform.tfstate\n  terraform destroy    # Clear managed resources from state",
	"kubectl":          "KUBECTL(1)\n  kubectl get pods -A          # Live status scanned from /opt/k8s-fix & /opt/k8s YAML\n  kubectl get svc -A           # Services & endpoints\n  kubectl describe pod <name>  # Inspect failure reason\n  kubectl logs <name>          # View simulated container logs",
	"apachectl":        "APACHECTL(8)\n  apachectl configtest   # Validate Apache VirtualHost syntax under /etc/apache2/sites-enabled",
	"nginx":            "NGINX(8)\n  nginx -t               # Test Nginx configuration syntax\n  nginx -s reload        # Reload Nginx after config fix",
	"sed":              "SED(1)\n  sed -i 's|OLD|NEW|g' file   # Surgical in-place replace (use | delimiter for paths/URLs)\n  grep -n 'OLD' file          # Always inspect matching lines first",
	"grep":             "GREP(1)\n  grep -n 'pattern' file        # Show line numbers\n  grep -nE 'a|b|c' file         # Extended regex alternation\n  grep -rn 'pattern' /etc/app/  # Recursive search",
	"awk":              "AWK(1)\n  awk '{print $1, $3}' file\n  awk -F: '$3 >= 1000 {print $1}' /etc/passwd",
	"find":             "FIND(1)\n  find /etc -name '*.conf'\n  find /var -type f -perm -4000",
	"apt":              "APT(8)\n  apt update && apt install -y tmux\n  apt remove -y pkg | apt list --installed",
	"dpkg":             "DPKG(1)\n  dpkg -l | grep tmux   # Verify packages installed via apt or ansible-playbook",
	"docker":           "DOCKER(1)\n  docker ps -a | docker images | docker run -d --name app nginx:1.27-alpine | docker logs app | docker rm -f app",
}

func (sb *Sandbox) registerBuiltins() {
	sb.builtins = map[string]cmdFunc{
		// Users & root
		"whoami":     sb.cmdWhoami,
		"id":         sb.cmdID,
		"groups":     sb.cmdGroups,
		"su":         sb.cmdSu,
		"sudo":       sb.cmdSudo,
		"useradd":    sb.cmdUseradd,
		"adduser":    sb.cmdUseradd,
		"usermod":    sb.cmdUsermod,
		"userdel":    sb.cmdUserdel,
		"groupadd":   sb.cmdGroupadd,
		"groupdel":   sb.cmdGroupdel,
		"groupmod":   sb.cmdGroupmod,
		"gpasswd":    sb.cmdGpasswd,
		"passwd":     sb.cmdPasswd,
		"chage":      sb.cmdChage,
		"chpasswd":   sb.cmdChpasswd,
		"visudo":     sb.cmdVisudo,
		"getent":     sb.cmdGetent,
		"who":        sb.cmdWho,
		"w":          sb.cmdWho,
		"last":       sb.cmdLast,
		"ssh-keygen": sb.cmdSSHKeygen,
		"ssh":        sb.cmdSSH,
		"exit":       sb.cmdExit,
		"logout":     sb.cmdExit,

		// Files & text
		"pwd":      sb.cmdPWD,
		"cd":       sb.cmdCD,
		"ls":       sb.cmdLS,
		"mkdir":    sb.cmdMkdir,
		"rmdir":    sb.cmdRM,
		"touch":    sb.cmdTouch,
		"echo":     sb.cmdEcho,
		"printf":   sb.cmdPrintf,
		"cat":      sb.cmdCat,
		"head":     func(c *cmdCtx, a []string) { sb.cmdHeadTail(c, a, false) },
		"tail":     func(c *cmdCtx, a []string) { sb.cmdHeadTail(c, a, true) },
		"tee":      sb.cmdTee,
		"cp":       sb.cmdCP,
		"mv":       sb.cmdMV,
		"rm":       sb.cmdRM,
		"ln":       sb.cmdLN,
		"readlink": sb.cmdReadlink,
		"chmod":    sb.cmdChmod,
		"chown":    sb.cmdChown,
		"chgrp":    sb.cmdChgrp,
		"umask":    sb.cmdUmask,
		"setfacl":  sb.cmdSetfacl,
		"getfacl":  sb.cmdGetfacl,
		"chattr":   sb.cmdChattr,
		"lsattr":   sb.cmdLsattr,
		"stat":     sb.cmdStat,
		"find":     sb.cmdFind,
		"grep":     sb.cmdGrep,
		"egrep":    sb.cmdGrep,
		"wc":       sb.cmdWC,
		"sort":     sb.cmdSort,
		"uniq":     sb.cmdUniq,
		"cut":      sb.cmdCut,
		"awk":      sb.cmdAwk,
		"sed":      sb.cmdSed,
		"tr":       sb.cmdTR,
		"tar":      sb.cmdTar,
		"md5sum":   func(c *cmdCtx, a []string) { sb.cmdHash(c, a, "md5") },
		"sha256sum": func(c *cmdCtx, a []string) { sb.cmdHash(c, a, "sha256") },
		"base64":   func(c *cmdCtx, a []string) { sb.cmdHash(c, a, "base64") },
		"which":    sb.cmdWhich,
		"du":       sb.cmdDU,
		"df":       sb.cmdDF,
		"test":     sb.cmdTest,
		"[":        sb.cmdTest,
		"true":     func(c *cmdCtx, _ []string) { c.exit = 0 },
		"set":      func(c *cmdCtx, _ []string) { c.exit = 0 },
		"false":    func(c *cmdCtx, _ []string) { c.exit = 1 },

		// System & services
		"ps":          sb.cmdPS,
		"top":         sb.cmdTop,
		"kill":        sb.cmdKill,
		"pkill":       sb.cmdPKill,
		"killall":     sb.cmdPKill,
		"pgrep":       sb.cmdPGrep,
		"renice":      sb.cmdRenice,
		"systemctl":   sb.cmdSystemctl,
		"journalctl":  sb.cmdJournalctl,
		"service":     func(c *cmdCtx, a []string) { if len(a) >= 2 { sb.cmdSystemctl(c, []string{a[1], a[0]}) } },
		"crontab":     sb.cmdCrontab,
		"sysctl":      sb.cmdSysctl,
		"hostname":    sb.cmdHostname,
		"hostnamectl": sb.cmdHostnamectl,
		"timedatectl": sb.cmdTimedatectl,
		"date":        func(c *cmdCtx, _ []string) { fmt.Fprintln(c.stdout, time.Now().Format(time.ANSIC)) },
		"uptime": func(c *cmdCtx, _ []string) {
			fmt.Fprintf(c.stdout, " %s up %s,  1 user,  load average: 0.24, 0.18, 0.14\n", time.Now().Format("15:04:05"), time.Since(sb.state.BootTime).Round(time.Minute))
		},
		"free": func(c *cmdCtx, _ []string) {
			fmt.Fprintln(c.stdout, "               total        used        free      shared  buff/cache   available\nMem:           3.8Gi       891Mi       2.0Gi        24Mi       932Mi       2.9Gi\nSwap:          2.0Gi          0B       2.0Gi")
		},
		"nproc": func(c *cmdCtx, _ []string) { fmt.Fprintln(c.stdout, "2") },
		"lscpu": func(c *cmdCtx, _ []string) {
			fmt.Fprintln(c.stdout, "Architecture:            x86_64\nCPU(s):                  2\nModel name:              Intel(R) Xeon(R) Platinum 8375C CPU @ 2.90GHz")
		},
		"uname": func(c *cmdCtx, a []string) {
			if len(a) > 0 && strings.Contains(a[0], "a") {
				fmt.Fprintf(c.stdout, "Linux %s %s #1 SMP PREEMPT_DYNAMIC x86_64 GNU/Linux\n", sb.state.Hostname, sb.state.Kernel)
			} else if len(a) > 0 && a[0] == "-r" {
				fmt.Fprintln(c.stdout, sb.state.Kernel)
			} else {
				fmt.Fprintln(c.stdout, "Linux")
			}
		},
		"env": func(c *cmdCtx, _ []string) {
			var ks []string
			for k := range c.session.Env {
				ks = append(ks, k)
			}
			sort.Strings(ks)
			for _, k := range ks {
				fmt.Fprintf(c.stdout, "%s=%s\n", k, c.session.Env[k])
			}
		},
		"export": func(c *cmdCtx, a []string) {
			for _, kv := range a {
				if parts := strings.SplitN(kv, "=", 2); len(parts) == 2 {
					c.session.Env[parts[0]] = parts[1]
				}
			}
		},
		"unset": func(c *cmdCtx, a []string) {
			for _, k := range a {
				delete(c.session.Env, k)
			}
		},
		"alias": func(c *cmdCtx, a []string) {
			if len(a) == 0 {
				for k, v := range c.session.Aliases {
					fmt.Fprintf(c.stdout, "alias %s='%s'\n", k, v)
				}
				return
			}
			for _, kv := range a {
				if parts := strings.SplitN(kv, "=", 2); len(parts) == 2 {
					c.session.Aliases[parts[0]] = parts[1]
				}
			}
		},
		"logger": func(c *cmdCtx, a []string) {
			sb.addJournalLocked(c.session.User, "info", strings.Join(a, " "))
		},
		"dmesg": func(c *cmdCtx, _ []string) {
			fmt.Fprintln(c.stdout, "[    0.000000] Linux version 6.8.0-51-generic\n[    1.240120] EXT4-fs (sda2): mounted filesystem with ordered data mode\n[    2.110440] eth0: Link is Up - 10Gbps/Full")
		},
		"history": func(c *cmdCtx, _ []string) {
			for i, h := range sb.state.History {
				fmt.Fprintf(c.stdout, "%5d  %s\n", i+1, h)
			}
		},
		"clear": func(c *cmdCtx, _ []string) {
			c.stdout.WriteString("\x1b[2J\x1b[H")
		},

		// Storage & LVM
		"lsblk":      sb.cmdLSBLK,
		"blkid":      sb.cmdBlkid,
		"pvcreate":   sb.cmdPVCreate,
		"pvs":        sb.cmdPVS,
		"vgcreate":   sb.cmdVGCreate,
		"vgextend":   sb.cmdVGExtend,
		"vgs":        sb.cmdVGS,
		"lvcreate":   sb.cmdLVCreate,
		"lvextend":   sb.cmdLVExtend,
		"lvs":        sb.cmdLVS,
		"mkfs.ext4":  func(c *cmdCtx, a []string) { sb.cmdMkfs(c, a, "ext4") },
		"mkfs.xfs":   func(c *cmdCtx, a []string) { sb.cmdMkfs(c, a, "xfs") },
		"resize2fs":  func(c *cmdCtx, _ []string) { fmt.Fprintln(c.stdout, "The filesystem is now extended to match the logical volume.") },
		"xfs_growfs": func(c *cmdCtx, _ []string) { fmt.Fprintln(c.stdout, "data blocks changed successfully.") },
		"mount":      sb.cmdMount,
		"umount":     sb.cmdUMount,
		"findmnt":    sb.cmdMount,
		"mkswap":     sb.cmdMkswap,
		"swapon":     sb.cmdSwapon,
		"swapoff":    func(c *cmdCtx, _ []string) { sb.state.Swap = nil },
		"lsof":       sb.cmdLSOF,

		// Net, firewall, DevOps
		"ip":           sb.cmdIP,
		"ifconfig":     sb.cmdIP,
		"ss":           sb.cmdSS,
		"netstat":      sb.cmdSS,
		"ping":         sb.cmdPing,
		"dig":          sb.cmdDig,
		"nslookup":     sb.cmdDig,
		"host":         sb.cmdDig,
		"curl":         sb.cmdCurl,
		"ufw":          sb.cmdUFW,
		"iptables":     sb.cmdIPTables,
		"firewall-cmd": sb.cmdFirewallCmd,
		"nginx":        sb.cmdNginx,
		"apt":          sb.cmdApt,
		"apt-get":      sb.cmdApt,
		"dnf":          sb.cmdApt,
		"yum":          sb.cmdApt,
		"dpkg":         func(c *cmdCtx, a []string) { sb.cmdApt(c, []string{"list"}) },
		"rpm":          func(c *cmdCtx, a []string) { sb.cmdApt(c, []string{"list"}) },
		"docker":       sb.cmdDocker,
		"git":          sb.cmdGit,
		"openssl":          sb.cmdOpenSSL,
		"ansible":          sb.cmdAnsible,
		"ansible-playbook": sb.cmdAnsiblePlaybook,
		"ansible-galaxy":   sb.cmdAnsibleGalaxy,
		"ansible-vault":    sb.cmdAnsibleVault,
		"terraform":        sb.cmdTerraform,
		"kubectl":          sb.cmdKubectl,
		"helm":             sb.cmdHelm,
		"promtool":         sb.cmdPromtool,
		"fail2ban-client":  sb.cmdFail2ban,
		"getenforce":       func(c *cmdCtx, a []string) { sb.cmdSELinux(c, a, "getenforce") },
		"sestatus":         func(c *cmdCtx, a []string) { sb.cmdSELinux(c, a, "sestatus") },
		"setenforce":       func(c *cmdCtx, a []string) { sb.cmdSELinux(c, a, "setenforce") },
		"aa-status":        func(c *cmdCtx, a []string) { sb.cmdSELinux(c, a, "aa-status") },
		"rsync":            sb.cmdRsync,
		"traceroute":       func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "traceroute") },
		"nc":               func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "nc") },
		"nmcli":            func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "nmcli") },
		"resolvectl":       func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "resolvectl") },
		"vmstat":           func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "vmstat") },
		"iostat":           func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "iostat") },
		"sar":              func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "sar") },
		"auditctl":         func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "auditctl") },
		"ausearch":         func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "ausearch") },
		"jq":               func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "jq") },
		"yq":               func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "yq") },
		"python3":          func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "python3") },
		"localectl":        func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "localectl") },
		"tcpdump":          func(c *cmdCtx, a []string) { sb.cmdNetToolsExtra(c, a, "tcpdump") },
		"apachectl":        func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "apachectl") },
		"apache2ctl":       func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "apache2ctl") },
		"httpd":            func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "httpd") },
		"catalina.sh":      func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "catalina.sh") },
		"haproxy":          func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "haproxy") },
		"caddy":            func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "caddy") },
		"traefik":          func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "traefik") },
		"gunicorn":         func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "gunicorn") },
		"uwsgi":            func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "uwsgi") },
		"pm2":              func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "pm2") },
		"pg_ctl":           func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "pg_ctl") },
		"mysql":            func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "mysql") },
		"redis-cli":        func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "redis-cli") },
		"wg":               func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "wg") },
		"nft":              func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "nft") },
		"kustomize":        func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "kustomize") },
		"argocd":           func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "argocd") },
		"flux":             func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "flux") },
		"aws":              func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "aws") },
		"gcloud":           func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "gcloud") },
		"az":               func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "az") },
		"trivy":            func(c *cmdCtx, a []string) { sb.cmdMiddlewareExtra(c, a, "trivy") },
		"man":              sb.cmdMan,
		"help":             sb.cmdHelp,
		"sleep":            func(c *cmdCtx, _ []string) {},
	}
}
