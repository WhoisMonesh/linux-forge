package linuxsim

import "time"

func defaultState(hostname string) *State {
	if hostname == "" {
		hostname = "srv-prod-01"
	}
	now := time.Now()
	return &State{
		Hostname: hostname,
		Distro:   "Ubuntu 24.04.2 LTS (Noble Numbat)",
		Kernel:   "6.8.0-51-generic",
		Timezone: "UTC",
		BootTime: now.Add(-(3*time.Hour + 42*time.Minute)),
		NextPID:  2150,
		NextUID:  1002,
		NextGID:  1002,
		Users: map[string]*User{
			"root":     {Name: "root", UID: 0, GID: 0, Comment: "root", Home: "/root", Shell: "/bin/bash", Password: "$6$rounds=5000$root$hashed"},
			"daemon":   {Name: "daemon", UID: 1, GID: 1, Comment: "daemon", Home: "/usr/sbin", Shell: "/usr/sbin/nologin", Password: "*"},
			"www-data": {Name: "www-data", UID: 33, GID: 33, Comment: "www-data", Home: "/var/www", Shell: "/usr/sbin/nologin", Password: "*"},
			"sshd":     {Name: "sshd", UID: 105, GID: 65534, Comment: "SSH Daemon", Home: "/run/sshd", Shell: "/usr/sbin/nologin", Password: "*"},
			"nobody":   {Name: "nobody", UID: 65534, GID: 65534, Comment: "nobody", Home: "/nonexistent", Shell: "/usr/sbin/nologin", Password: "*"},
			"student":  {Name: "student", UID: 1000, GID: 1000, Comment: "Lab Student", Home: "/home/student", Shell: "/bin/bash", Password: "$6$rounds=5000$stud$hashed"},
			"ops":      {Name: "ops", UID: 1001, GID: 1001, Comment: "Operations Engineer", Home: "/home/ops", Shell: "/bin/bash", Password: "$6$rounds=5000$ops$hashed"},
		},
		Groups: map[string]*Group{
			"root":     {Name: "root", GID: 0, Members: []string{"root"}},
			"sudo":     {Name: "sudo", GID: 27, Members: []string{"student", "ops"}},
			"wheel":    {Name: "wheel", GID: 10, Members: []string{"root"}},
			"www-data": {Name: "www-data", GID: 33, Members: []string{"www-data"}},
			"docker":   {Name: "docker", GID: 998, Members: []string{"ops"}},
			"nogroup":  {Name: "nogroup", GID: 65534, Members: []string{}},
			"student":  {Name: "student", GID: 1000, Members: []string{"student"}},
			"ops":      {Name: "ops", GID: 1001, Members: []string{"ops"}},
		},
		Meta: map[string]*FileMeta{},
		Units: map[string]*Unit{
			"sshd.service":       {Name: "sshd.service", Description: "OpenBSD Secure Shell server", LoadState: "loaded", Active: "active", SubState: "running", Enabled: true, MainPID: 812, ExecStart: "/usr/sbin/sshd -D", User: "root", Restart: "on-failure", Port: 22, Proto: "tcp"},
			"nginx.service":      {Name: "nginx.service", Description: "A high performance web server and reverse proxy", LoadState: "loaded", Active: "active", SubState: "running", Enabled: true, MainPID: 1124, ExecStart: "/usr/sbin/nginx -g 'daemon off;'", User: "www-data", Restart: "always", Port: 80, Proto: "tcp"},
			"cron.service":       {Name: "cron.service", Description: "Regular background program processing daemon", LoadState: "loaded", Active: "active", SubState: "running", Enabled: true, MainPID: 745, ExecStart: "/usr/sbin/cron -f", User: "root", Restart: "always"},
			"rsyslog.service":    {Name: "rsyslog.service", Description: "System Logging Service", LoadState: "loaded", Active: "active", SubState: "running", Enabled: true, MainPID: 698, ExecStart: "/usr/sbin/rsyslogd -n", User: "root", Restart: "on-failure"},
			"docker.service":     {Name: "docker.service", Description: "Docker Application Container Engine", LoadState: "loaded", Active: "active", SubState: "running", Enabled: true, MainPID: 1301, ExecStart: "/usr/bin/dockerd", User: "root", Restart: "always"},
			"postgresql.service": {Name: "postgresql.service", Description: "PostgreSQL Cluster 16-main", LoadState: "loaded", Active: "active", SubState: "running", Enabled: true, MainPID: 1450, ExecStart: "/usr/lib/postgresql/16/bin/postgres", User: "postgres", Restart: "on-failure", Port: 5432, Proto: "tcp"},
			"redis.service":      {Name: "redis.service", Description: "Advanced key-value store", LoadState: "loaded", Active: "inactive", SubState: "dead", Enabled: false, MainPID: 0, ExecStart: "/usr/bin/redis-server", User: "redis", Restart: "always", Port: 6379, Proto: "tcp"},
			"ufw.service":        {Name: "ufw.service", Description: "Uncomplicated firewall", LoadState: "loaded", Active: "active", SubState: "exited", Enabled: true, MainPID: 0, ExecStart: "/lib/ufw/ufw-init start", User: "root"},
		},
		Processes: []*Process{
			{PID: 1, PPID: 0, User: "root", CPU: 0.1, Mem: 0.3, VSZ: 169432, RSS: 13100, TTY: "?", Stat: "Ss", Start: "12:08", Time: "0:04", Command: "/sbin/init"},
			{PID: 698, PPID: 1, User: "root", CPU: 0.0, Mem: 0.2, VSZ: 222400, RSS: 8420, TTY: "?", Stat: "Ssl", Start: "12:08", Time: "0:01", Command: "/usr/sbin/rsyslogd -n"},
			{PID: 745, PPID: 1, User: "root", CPU: 0.0, Mem: 0.1, VSZ: 11200, RSS: 3200, TTY: "?", Stat: "Ss", Start: "12:08", Time: "0:00", Command: "/usr/sbin/cron -f"},
			{PID: 812, PPID: 1, User: "root", CPU: 0.0, Mem: 0.2, VSZ: 15432, RSS: 9100, TTY: "?", Stat: "Ss", Start: "12:08", Time: "0:00", Command: "sshd: /usr/sbin/sshd -D [listener]", Port: 22, Proto: "tcp"},
			{PID: 1124, PPID: 1, User: "root", CPU: 0.1, Mem: 0.4, VSZ: 55210, RSS: 16200, TTY: "?", Stat: "Ss", Start: "12:08", Time: "0:02", Command: "nginx: master process /usr/sbin/nginx", Port: 80, Proto: "tcp"},
			{PID: 1125, PPID: 1124, User: "www-data", CPU: 0.2, Mem: 0.3, VSZ: 56040, RSS: 12400, TTY: "?", Stat: "S", Start: "12:08", Time: "0:03", Command: "nginx: worker process"},
			{PID: 1301, PPID: 1, User: "root", CPU: 0.4, Mem: 1.8, VSZ: 1842300, RSS: 72400, TTY: "?", Stat: "Ssl", Start: "12:09", Time: "0:19", Command: "/usr/bin/dockerd -H fd://"},
			{PID: 1450, PPID: 1, User: "postgres", CPU: 0.3, Mem: 2.1, VSZ: 215400, RSS: 84200, TTY: "?", Stat: "Ss", Start: "12:09", Time: "0:11", Command: "/usr/lib/postgresql/16/bin/postgres", Port: 5432, Proto: "tcp"},
		},
		UFWEnabled: true,
		UFWDefault: "deny",
		UFWRules:   []UFWRule{{Num: 1, To: "22/tcp", Action: "ALLOW IN", From: "Anywhere"}},
		IPTables:   []string{"-P INPUT DROP", "-P FORWARD DROP", "-P OUTPUT ACCEPT", "-A INPUT -p tcp --dport 22 -j ACCEPT"},
		FirewallD:  []string{"ssh"},
		Sysctl: map[string]string{
			"net.ipv4.ip_forward":           "0",
			"net.ipv4.tcp_syncookies":       "1",
			"net.core.somaxconn":            "128",
			"vm.swappiness":                 "60",
			"fs.file-max":                   "1048576",
			"kernel.pid_max":                "4194304",
			"kernel.kptr_restrict":          "1",
			"net.ipv4.conf.all.rp_filter":   "1",
			"net.ipv4.icmp_echo_ignore_all": "0",
		},
		Packages: map[string]*Package{
			"openssh-server": {Name: "openssh-server", Version: "1:9.6p1-3ubuntu13", Arch: "amd64", Installed: true, Description: "secure shell (SSH) server"},
			"nginx":          {Name: "nginx", Version: "1.24.0-2ubuntu7", Arch: "amd64", Installed: true, Description: "web/proxy server"},
			"curl":           {Name: "curl", Version: "8.5.0-2ubuntu10", Arch: "amd64", Installed: true, Description: "HTTP CLI client"},
			"git":            {Name: "git", Version: "1:2.43.0-1ubuntu7", Arch: "amd64", Installed: true, Description: "version control system"},
			"ufw":            {Name: "ufw", Version: "0.36.2-6", Arch: "all", Installed: true, Description: "uncomplicated firewall"},
			"lvm2":           {Name: "lvm2", Version: "2.03.16-3ubuntu3", Arch: "amd64", Installed: true, Description: "Logical Volume Manager"},
			"acl":            {Name: "acl", Version: "2.3.2-1", Arch: "amd64", Installed: true, Description: "POSIX ACL utilities"},
			"jq":             {Name: "jq", Version: "1.7.1-3build1", Arch: "amd64", Installed: true, Description: "JSON processor"},
			"htop":           {Name: "htop", Version: "3.3.0-4build1", Arch: "amd64", Installed: false, Description: "interactive process viewer"},
			"fail2ban":       {Name: "fail2ban", Version: "1.0.2-3", Arch: "all", Installed: false, Description: "ban brute-force hosts"},
			"rsync":          {Name: "rsync", Version: "3.2.7-1ubuntu1", Arch: "amd64", Installed: false, Description: "fast remote file copy"},
			"tmux":           {Name: "tmux", Version: "3.4-1build1", Arch: "amd64", Installed: false, Description: "terminal multiplexer"},
			"certbot":        {Name: "certbot", Version: "2.9.0-1", Arch: "all", Installed: false, Description: "TLS certificate automation"},
			"tree":           {Name: "tree", Version: "2.1.1-2ubuntu3", Arch: "amd64", Installed: false, Description: "directory tree viewer"},
			"redis-server":   {Name: "redis-server", Version: "5:7.0.15-1build2", Arch: "amd64", Installed: true, Description: "key-value database"},
			"postgresql":     {Name: "postgresql", Version: "16+257build1", Arch: "all", Installed: true, Description: "SQL database"},
			"docker.io":      {Name: "docker.io", Version: "24.0.7-0ubuntu4", Arch: "amd64", Installed: true, Description: "container runtime"},
		},
		Disks: []*Disk{
			{Name: "sda", Size: "40G", SizeGB: 40, Type: "disk"},
			{Name: "sda1", Size: "1G", SizeGB: 1, Type: "part", FSType: "vfat", UUID: "7A3C-91F2", Mount: "/boot/efi", Parent: "sda"},
			{Name: "sda2", Size: "39G", SizeGB: 39, Type: "part", FSType: "ext4", UUID: "e1b8d4a0-5234-4f88-9b7a-112233445566", Mount: "/", Parent: "sda"},
			{Name: "sdb", Size: "20G", SizeGB: 20, Type: "disk"},
			{Name: "sdc", Size: "20G", SizeGB: 20, Type: "disk"},
		},
		PVs: map[string]*PV{}, VGs: map[string]*VG{}, LVs: map[string]*LV{},
		Mounts: []*Mount{
			{Source: "/dev/sda2", Target: "/", FSType: "ext4", Options: "rw,relatime", SizeGB: 39, UsedGB: 11},
			{Source: "/dev/sda1", Target: "/boot/efi", FSType: "vfat", Options: "rw,relatime", SizeGB: 1, UsedGB: 0},
			{Source: "tmpfs", Target: "/tmp", FSType: "tmpfs", Options: "rw,nosuid,nodev", SizeGB: 2, UsedGB: 0},
		},
		Swap:     []string{},
		Crontabs: map[string][]string{"root": {"0 2 * * * /usr/local/bin/log-rotate.sh"}},
		Containers: map[string]*Container{
			"api-gateway":   {ID: "9c4e21a8f3b2", Name: "api-gateway", Image: "nginx:1.27-alpine", Status: "Up 3 hours", Running: true, Ports: "0.0.0.0:8080->80/tcp", Command: "nginx -g 'daemon off;'", Logs: []string{"127.0.0.1 GET /healthz 200 OK"}},
			"metrics-agent": {ID: "4b12d9e7a001", Name: "metrics-agent", Image: "prom/node-exporter:v1.8.2", Status: "Up 3 hours", Running: true, Ports: "0.0.0.0:9100->9100/tcp", Command: "/bin/node_exporter", Logs: []string{"Listening on :9100"}},
		},
		Images: []string{"nginx:1.27-alpine", "alpine:3.20", "ubuntu:24.04", "prom/node-exporter:v1.8.2", "redis:7-alpine"},
		DNSRecords: map[string]string{
			"localhost": "127.0.0.1", hostname: "10.20.30.10",
			"db.internal": "10.20.30.25", "cache.internal": "10.20.30.26",
			"api.internal": "10.20.30.10", "monitoring.internal": "10.20.30.40",
		},
		Interfaces: []NetIface{
			{Name: "lo", MAC: "00:00:00:00:00:00", IP: "127.0.0.1", CIDR: "8", State: "UNKNOWN", MTU: 65536},
			{Name: "eth0", MAC: "52:54:00:12:34:56", IP: "10.20.30.10", CIDR: "24", State: "UP", MTU: 1500},
			{Name: "docker0", MAC: "02:42:ac:11:00:01", IP: "172.17.0.1", CIDR: "16", State: "UP", MTU: 1500},
		},
		Routes: []string{
			"default via 10.20.30.1 dev eth0 proto static",
			"10.20.30.0/24 dev eth0 proto kernel scope link src 10.20.30.10",
		},
		Journal: []JournalEntry{
			{Time: now.Add(-3 * time.Hour).Format("Jan _2 15:04:05"), Unit: "systemd", Level: "info", Message: "Started OpenBSD Secure Shell server."},
			{Time: now.Add(-3 * time.Hour).Format("Jan _2 15:04:05"), Unit: "nginx.service", Level: "info", Message: "Started nginx web server."},
			{Time: now.Add(-2 * time.Hour).Format("Jan _2 15:04:05"), Unit: "sshd.service", Level: "warning", Message: "Failed password for invalid user admin from 203.0.113.45 port 54211 ssh2"},
			{Time: now.Add(-1 * time.Hour).Format("Jan _2 15:04:05"), Unit: "postgresql.service", Level: "info", Message: "database system is ready to accept connections"},
		},
		Repos: map[string]*GitRepo{},
		HTTPEndpoints: map[string]HTTPEndpoint{
			"http://localhost/":             {Status: 200, Body: "<h1>Welcome to nginx!</h1>\n"},
			"http://127.0.0.1/":             {Status: 200, Body: "<h1>Welcome to nginx!</h1>\n"},
			"http://localhost/healthz":      {Status: 200, Body: "{\"status\":\"ok\"}\n"},
			"http://127.0.0.1:8080/healthz": {Status: 200, Body: "{\"status\":\"ok\",\"service\":\"api-gateway\"}\n"},
			"http://127.0.0.1:9100/metrics": {Status: 200, Body: "node_load1 0.24\n"},
		},
	}
}

func (sb *Sandbox) seedBaseFilesystemLocked() error {
	dirs := []string{
		"/bin", "/sbin", "/usr/bin", "/usr/sbin", "/usr/local/bin", "/usr/local/sbin",
		"/etc", "/etc/ssh", "/etc/sudoers.d", "/etc/systemd/system", "/etc/nginx/sites-available",
		"/etc/nginx/sites-enabled", "/etc/nginx/conf.d", "/etc/cron.d", "/etc/skel",
		"/etc/sysctl.d", "/etc/security", "/etc/ssl/certs", "/etc/ssl/private",
		"/var/log", "/var/log/nginx", "/var/www/html", "/var/spool/cron/crontabs",
		"/var/backups", "/var/tmp", "/tmp", "/root", "/root/.ssh",
		"/home/student", "/home/student/.ssh", "/home/ops", "/home/ops/.ssh",
		"/opt", "/srv", "/mnt", "/data", "/proc", "/dev",
	}
	for _, d := range dirs {
		mode := uint32(0o755)
		uid, gid := 0, 0
		switch d {
		case "/tmp", "/var/tmp":
			mode = 0o1777
		case "/root", "/root/.ssh", "/etc/ssl/private":
			mode = 0o700
		case "/etc/sudoers.d":
			mode = 0o750
		case "/home/student", "/home/student/.ssh":
			uid, gid = 1000, 1000
			mode = 0o750
		case "/home/ops", "/home/ops/.ssh":
			uid, gid = 1001, 1001
			mode = 0o750
		}
		if err := sb.mkdirAllLocked(d, uid, gid, mode); err != nil {
			return err
		}
	}
	files := []struct {
		p, c    string
		u, g    int
		m       uint32
	}{
		{"/etc/hostname", sb.state.Hostname + "\n", 0, 0, 0o644},
		{"/etc/os-release", "PRETTY_NAME=\"Ubuntu 24.04.2 LTS\"\nNAME=\"Ubuntu\"\nVERSION_ID=\"24.04\"\nID=ubuntu\n", 0, 0, 0o644},
		{"/etc/hosts", "127.0.0.1 localhost\n10.20.30.10 " + sb.state.Hostname + "\n10.20.30.25 db.internal\n10.20.30.26 cache.internal\n", 0, 0, 0o644},
		{"/etc/resolv.conf", "nameserver 10.20.30.1\nnameserver 8.8.8.8\nsearch internal\n", 0, 0, 0o644},
		{"/etc/fstab", "# <file system> <mount point> <type> <options> <dump> <pass>\nUUID=e1b8d4a0-5234-4f88-9b7a-112233445566 / ext4 defaults 0 1\nUUID=7A3C-91F2 /boot/efi vfat defaults 0 1\n", 0, 0, 0o644},
		{"/etc/sudoers", "# /etc/sudoers\nDefaults\tenv_reset\nroot\tALL=(ALL:ALL) ALL\n%sudo\tALL=(ALL:ALL) ALL\n%wheel\tALL=(ALL:ALL) ALL\n#includedir /etc/sudoers.d\n", 0, 0, 0o440},
		{"/etc/sudoers.d/student", "student ALL=(ALL) NOPASSWD:ALL\n", 0, 0, 0o440},
		{"/etc/ssh/sshd_config", "Port 22\nPermitRootLogin yes\nPasswordAuthentication yes\nPubkeyAuthentication yes\nMaxAuthTries 6\nX11Forwarding no\nUsePAM yes\n", 0, 0, 0o644},
		{"/etc/sysctl.conf", "# /etc/sysctl.conf\nnet.ipv4.tcp_syncookies=1\nnet.ipv4.ip_forward=0\nvm.swappiness=60\n", 0, 0, 0o644},
		{"/etc/crontab", "0 2 * * * root /usr/local/bin/log-rotate.sh\n", 0, 0, 0o644},
		{"/etc/nginx/nginx.conf", "user www-data;\nworker_processes auto;\nevents { worker_connections 1024; }\nhttp {\n    include /etc/nginx/sites-enabled/*;\n    access_log /var/log/nginx/access.log;\n    error_log /var/log/nginx/error.log;\n}\n", 0, 0, 0o644},
		{"/etc/nginx/sites-available/default", "server {\n    listen 80 default_server;\n    server_name _;\n    root /var/www/html;\n    location / { try_files $uri $uri/ =404; }\n    location /healthz { return 200 '{\"status\":\"ok\"}'; }\n}\n", 0, 0, 0o644},
		{"/var/www/html/index.html", "<h1>Welcome to linux-forge!</h1>\n", 33, 33, 0o644},
		{"/var/log/syslog", "Dec 28 12:08:01 " + sb.state.Hostname + " systemd[1]: Started rsyslog.\nDec 28 12:08:04 " + sb.state.Hostname + " sshd[812]: Server listening on 0.0.0.0 port 22.\n", 0, 0, 0o640},
		{"/var/log/auth.log", "Dec 28 12:15:11 " + sb.state.Hostname + " sshd[1021]: Accepted publickey for ops from 10.20.30.5 port 52110 ssh2\nDec 28 13:02:44 " + sb.state.Hostname + " sshd[1140]: Failed password for invalid user admin from 203.0.113.45 port 54211 ssh2\nDec 28 13:02:46 " + sb.state.Hostname + " sshd[1141]: Failed password for invalid user admin from 203.0.113.45 port 54212 ssh2\nDec 28 13:02:48 " + sb.state.Hostname + " sshd[1142]: Failed password for root from 203.0.113.45 port 54213 ssh2\nDec 28 13:05:10 " + sb.state.Hostname + " sshd[1199]: Failed password for root from 198.51.100.77 port 41002 ssh2\nDec 28 13:05:12 " + sb.state.Hostname + " sshd[1200]: Failed password for root from 198.51.100.77 port 41003 ssh2\n", 0, 0, 0o640},
		{"/var/log/nginx/access.log", "10.20.30.5 - - [28/Dec/2026:12:10:01 +0000] \"GET / HTTP/1.1\" 200 102\n203.0.113.99 - - [28/Dec/2026:12:11:12 +0000] \"GET /api/checkout HTTP/1.1\" 502 157\n203.0.113.99 - - [28/Dec/2026:12:11:15 +0000] \"GET /api/checkout HTTP/1.1\" 502 157\n198.51.100.12 - - [28/Dec/2026:12:12:00 +0000] \"POST /api/login HTTP/1.1\" 401 64\n", 33, 33, 0o640},
		{"/var/log/nginx/error.log", "2026/12/28 12:11:12 [error] connect() failed (111: Connection refused) while connecting to upstream http://127.0.0.1:9000/api/checkout\n", 33, 33, 0o640},
		{"/usr/local/bin/log-rotate.sh", "#!/usr/bin/env bash\necho rotated >> /var/log/syslog\n", 0, 0, 0o755},
		{"/root/README.txt", "Welcome to linux-forge isolated root lab!\nRun 'help' or 'man <cmd>'.\n", 0, 0, 0o644},
		{"/etc/security/limits.conf", "* soft nofile 4096\n* hard nofile 65536\n", 0, 0, 0o644},
		{"/home/student/welcome.txt", "Hello student! Try 'sudo -i' or 'su - root'.\n", 1000, 1000, 0o644},
		{"/home/ops/notes.txt", "Prod DB: db.internal:5432\nCache: cache.internal:6379\n", 1001, 1001, 0o644},
	}
	for _, f := range files {
		if err := sb.writeFileRawLocked(f.p, f.c, f.u, f.g, f.m); err != nil {
			return err
		}
	}
	sb.state.Meta["/etc/nginx/sites-enabled/default"] = &FileMeta{UID: 0, GID: 0, Mode: 0o777, Symlink: "/etc/nginx/sites-available/default"}
	sb.syncIdentityFilesLocked()
	return nil
}
