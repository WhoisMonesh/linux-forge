package server

import "net/http"

type StudyGuide struct {
	ID       string `json:"id"`
	Title    string `json:"title"`
	Category string `json:"category"`
	Level    string `json:"level"`
	ReadTime string `json:"readTime"`
	Summary  string `json:"summary"`
	Markdown string `json:"markdown"`
}

var builtInGuides = []StudyGuide{
	{
		ID:       "users-root-sudo",
		Title:    "Users, Root, Sudo & PAM Deep Dive",
		Category: "Linux Core",
		Level:    "beginner",
		ReadTime: "6 min",
		Summary:  "Master UID/GID internals, /etc/passwd vs /etc/shadow, safe sudoers.d rules, password aging, and locking compromised accounts.",
		Markdown: `## Identity Files on Linux
- **/etc/passwd** (` + "`0644`" + `): username, UID, primary GID, comment, home, login shell.
- **/etc/shadow** (` + "`0640`" + `): hashed password, last change, min/max/warn days, lock prefix (` + "`!`" + `/` + "`*`" + `).
- **/etc/group** (` + "`0644`" + `): group name, GID, comma-separated supplementary members.

## Everyday Admin Commands
` + "```bash" + `
# Create admin user with home dir, bash shell, and sudo group
useradd -m -s /bin/bash -G sudo alice

# Create non-login service account (blocks interactive SSH)
useradd -r -s /usr/sbin/nologin appworker

# Append to group (ALWAYS include -a with -G!)
usermod -aG docker alice

# Enforce 90-day password expiration & inspect aging
chage -M 90 alice
chage -l alice

# Lock departing user & disable login shell
usermod -L -s /usr/sbin/nologin contractor

# Delete user + home directory
userdel -r tempuser
` + "```" + `

## Least-Privilege Sudoers Drop-Ins
Never edit ` + "`" + `/etc/sudoers` + "`" + ` directly. Always place rules inside ` + "`" + `/etc/sudoers.d/<name>` + "`" + ` with mode ` + "`" + `0440` + "`" + ` and validate with ` + "`" + `visudo -cf` + "`" + `:

` + "```bash" + `
echo 'deploy ALL=(ALL) NOPASSWD:/usr/bin/systemctl restart nginx' > /etc/sudoers.d/deploy
chmod 0440 /etc/sudoers.d/deploy
visudo -cf /etc/sudoers.d/deploy
` + "```",
	},
	{
		ID:       "permissions-acls",
		Title:    "Permissions, Special Bits (SUID/SGID/Sticky) & ACLs",
		Category: "Linux Core",
		Level:    "beginner",
		ReadTime: "5 min",
		Summary:  "Complete octal & symbolic permissions table, SUID/SGID/Sticky mechanics, POSIX ACLs, and immutable attributes.",
		Markdown: `## Special Permission Bits
| Bit | Octal | Example | Effect |
|---|---:|---|---|
| **SUID** | ` + "`" + `4000` + "`" + ` | ` + "`" + `chmod 4755 /bin/tool` + "`" + ` | Executes with **file owner's** privileges (audit often!) |
| **SGID** | ` + "`" + `2000` + "`" + ` | ` + "`" + `chmod 2770 /srv/team` + "`" + ` | New files inherit **directory's group** |
| **Sticky** | ` + "`" + `1000` + "`" + ` | ` + "`" + `chmod 1777 /tmp/drop` + "`" + ` | Only file owner or root can delete files |

## Common Patterns
` + "```bash" + `
# Shared team collaboration directory
mkdir -p /srv/engineering
chown root:eng /srv/engineering
chmod 2770 /srv/engineering

# Lock down secret env/key files
chmod 0600 /etc/ssl/private/app.key /opt/app/.env

# Fine-grained POSIX ACLs
setfacl -m u:maya:rwx /opt/report.csv
getfacl /opt/report.csv

# Protect critical config even from root overwrite
chattr +i /etc/prod-license.key
lsattr /etc/prod-license.key

# Hunt unexpected SUID binaries
find /opt -type f -perm -4000
` + "```",
	},
	{
		ID:       "systemd-journald",
		Title:    "Systemd Units, Timers, Slices & Journald",
		Category: "Linux Internals",
		Level:    "intermediate",
		ReadTime: "7 min",
		Summary:  "Write production-ready .service, .timer, .socket, and .slice units and debug outages with journalctl.",
		Markdown: `## Service Unit Template
Place custom units in ` + "`" + `/etc/systemd/system/` + "`" + ` and always run ` + "`" + `systemctl daemon-reload` + "`" + `:

` + "```bash" + `
cat <<'EOF' > /etc/systemd/system/payments-api.service
[Unit]
Description=Payments API Service
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=appworker
EnvironmentFile=/etc/default/payments-api
ExecStart=/usr/local/bin/payments-api
Restart=on-failure
RestartSec=3
MemoryMax=512M
PrivateTmp=true
NoNewPrivileges=true

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now payments-api.service
systemctl status payments-api.service
` + "```" + `

## Debugging & Operations
` + "```bash" + `
journalctl -u nginx.service -n 50 --no-pager
systemctl list-units --failed
systemctl mask redis.service    # symlink to /dev/null
systemctl unmask redis.service
` + "```",
	},
	{
		ID:       "apache-httpd-guide",
		Title:    "Apache HTTP Server (httpd) Production Guide",
		Category: "Web & Middleware",
		Level:    "intermediate",
		ReadTime: "6 min",
		Summary:  "VirtualHosts, mod_proxy reverse proxies, mod_ssl TLS 1.2/1.3 hardening, mod_rewrite HTTPS redirects, and safe reloads.",
		Markdown: `## Reverse Proxy + VirtualHost
` + "```bash" + `
cat <<'EOF' > /etc/apache2/sites-available/api.conf
<VirtualHost *:80>
    ServerName api.corp.internal
    ProxyPreserveHost On
    ProxyPass / http://127.0.0.1:8080/
    ProxyPassReverse / http://127.0.0.1:8080/
    Header always set X-Content-Type-Options nosniff
    Header always set X-Frame-Options DENY
</VirtualHost>
EOF

ln -sfn /etc/apache2/sites-available/api.conf /etc/apache2/sites-enabled/api.conf
apachectl configtest
` + "```" + `

## Hardening Checklist
- Disable weak protocols: ` + "`" + `SSLProtocol all -SSLv3 -TLSv1 -TLSv1.1` + "`" + `
- Disable directory listing: ` + "`" + `Options -Indexes` + "`" + `
- Always inspect modules with ` + "`" + `apachectl -M` + "`" + ` and validate with ` + "`" + `apachectl configtest` + "`" + ` before reload.`,
	},
	{
		ID:       "tomcat-jvm-guide",
		Title:    "Apache Tomcat & JVM Tuning Handbook",
		Category: "Web & Middleware",
		Level:    "intermediate",
		ReadTime: "7 min",
		Summary:  "Tune heap/G1GC in setenv.sh, configure HTTP connectors, JNDI DataSources, least-privilege RBAC, and systemd isolation.",
		Markdown: `## Golden Rule: Use ` + "`" + `bin/setenv.sh` + "`" + `
Never edit ` + "`" + `catalina.sh` + "`" + ` directly — upgrades overwrite it. Create executable ` + "`" + `bin/setenv.sh` + "`" + `:

` + "```bash" + `
cat <<'EOF' > /opt/tomcat/bin/setenv.sh
#!/usr/bin/env bash
export CATALINA_OPTS="-Xms1024m -Xmx1024m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError -XX:HeapDumpPath=/var/log/tomcat"
EOF
chmod +x /opt/tomcat/bin/setenv.sh
catalina.sh configtest
` + "```" + `

## Connector & RBAC Essentials
- Set ` + "`" + `maxThreads` + "`" + `, ` + "`" + `connectionTimeout` + "`" + `, and ` + "`" + `redirectPort` + "`" + ` in ` + "`" + `conf/server.xml` + "`" + `.
- Define pooled PostgreSQL/MySQL connections via ` + "`" + `<Resource name="jdbc/appDS" .../>` + "`" + ` in ` + "`" + `conf/context.xml` + "`" + `.
- Restrict ` + "`" + `conf/tomcat-users.xml` + "`" + ` permissions to **` + "`" + `0600` + "`" + `** and grant only ` + "`" + `manager-script` + "`" + ` for CI deploys.`,
	},
	{
		ID:       "nginx-haproxy-appservers",
		Title:    "Nginx, HAProxy, Gunicorn, PM2 & App Servers",
		Category: "Web & Middleware",
		Level:    "advanced",
		ReadTime: "6 min",
		Summary:  "Diagnose 502/504 outages, tune upstream pools, and configure HAProxy, Caddy, Traefik, Gunicorn, PHP-FPM, and Varnish.",
		Markdown: `## Fast 502 / 504 Triage Flow
1. **Validate syntax:** ` + "`" + `nginx -t` + "`" + ` or ` + "`" + `haproxy -c -f /etc/haproxy/haproxy.cfg` + "`" + `
2. **Check listening upstream:** ` + "`" + `ss -tulpn` + "`" + ` (is backend alive on expected port?)
3. **Check error log:** ` + "`" + `tail -n 30 /var/log/nginx/error.log` + "`" + `
4. **Check timeouts:** increase ` + "`" + `proxy_read_timeout 60s;` + "`" + ` if slow upstream causes 504.
5. **Check headers:** forward ` + "`" + `X-Real-IP` + "`" + ` and ` + "`" + `X-Forwarded-For` + "`" + `.

## Production Nginx Security Snippet
` + "```bash" + `
server_tokens off;
ssl_protocols TLSv1.2 TLSv1.3;
client_max_body_size 50m;
limit_req_zone $binary_remote_addr zone=api:10m rate=10r/s;
` + "```",
	},
	{
		ID:       "storage-lvm-zfs-dr",
		Title:    "Storage, LVM, ZFS, RAID, /etc/fstab & Backups",
		Category: "Infrastructure",
		Level:    "intermediate",
		ReadTime: "7 min",
		Summary:  "Exact LVM creation & online expansion order, UUID fstab safety, inode checks, ZFS datasets, NFS exports, and Restic DR.",
		Markdown: `## LVM Step-by-Step Workflow
` + "```bash" + `
pvcreate /dev/sdb
vgcreate vg_data /dev/sdb
lvcreate -L 10G -n lv_app vg_data
mkfs.ext4 /dev/vg_data/lv_app
mkdir -p /data
mount /dev/vg_data/lv_app /data

# Grow online later:
lvextend -L +5G -r /dev/vg_data/lv_app
` + "```" + `

## Troubleshooting Disk Full Errors
- Check byte usage: ` + "`" + `df -h` + "`" + ` and ` + "`" + `du -sh /var/log/*` + "`" + `
- Check **inode exhaustion**: ` + "`" + `df -i` + "`" + ` (millions of tiny files can exhaust inodes even with free GBs!)
- Always mount by **` + "`" + `UUID=` + "`" + `** in ` + "`" + `/etc/fstab` + "`" + ` and test with ` + "`" + `mount -a` + "`" + `.`,
	},
	{
		ID:       "networking-dns-vpn-fw",
		Title:    "Networking, DNS, WireGuard VPN & Firewalls",
		Category: "Networking",
		Level:    "advanced",
		ReadTime: "6 min",
		Summary:  "Debug routing, DNS zones, socket states, UFW/nftables policies, Keepalived VRRP failover, and WireGuard tunnels.",
		Markdown: `## Essential Diagnostics
` + "```bash" + `
ip addr && ip route          # interfaces & routing table
ss -tulpn                    # listening TCP/UDP sockets + PIDs
dig +short db.internal       # concise DNS resolution
traceroute db.internal       # hop-by-hop latency
ufw status numbered          # indexed firewall rules
sysctl -w net.ipv4.ip_forward=1
` + "```" + `

## Firewall Best Practice
Always default-deny inbound, explicitly allow SSH first (avoid lockouts!), then allow only required service ports (` + "`" + `443/tcp` + "`" + `, internal ` + "`" + `5432/tcp` + "`" + `, etc.).`,
	},
	{
		ID:       "security-cis-hardening",
		Title:    "CIS Linux Hardening, SSH, auditd & Fail2ban",
		Category: "Security",
		Level:    "advanced",
		ReadTime: "6 min",
		Summary:  "Harden SSH, eliminate SUID risks, restrict kernel pointers, monitor critical files with auditd, and stop brute-force attacks.",
		Markdown: `## Top 8 High-Impact Linux Hardening Controls
1. **SSH:** ` + "`" + `PermitRootLogin no` + "`" + `, ` + "`" + `PasswordAuthentication no` + "`" + `, ` + "`" + `MaxAuthTries 3` + "`" + `, ` + "`" + `AllowUsers ops` + "`" + `
2. **Firewall:** ` + "`" + `ufw default deny incoming && ufw allow 22/tcp && ufw enable` + "`" + `
3. **Secrets & Keys:** ` + "`" + `chmod 0600 ~/.ssh/id_ed25519 /etc/ssl/private/*.key` + "`" + `
4. **Shadow/Sudoers:** ` + "`" + `chmod 0640 /etc/shadow` + "`" + ` & ` + "`" + `chmod 0440 /etc/sudoers` + "`" + `
5. **SUID Audit:** ` + "`" + `find / -type f -perm -4000` + "`" + `
6. **Kernel:** ` + "`" + `sysctl -w kernel.kptr_restrict=2` + "`" + ` & ` + "`" + `kernel.dmesg_restrict=1` + "`" + `
7. **Brute-Force:** Enable ` + "`" + `fail2ban` + "`" + ` sshd jail + parse ` + "`" + `/var/log/auth.log` + "`" + `
8. **Auditd:** Watch ` + "`" + `/etc/passwd` + "`" + `, ` + "`" + `/etc/shadow` + "`" + `, ` + "`" + `/etc/sudoers` + "`" + `, and ` + "`" + `/etc/ssh/sshd_config` + "`" + `.`,
	},
	{
		ID:       "ansible-reference",
		Title:    "Ansible Automation & Idempotency Guide",
		Category: "IaC & DevOps",
		Level:    "intermediate",
		ReadTime: "6 min",
		Summary:  "Structure inventories, roles, group_vars, AES256 vault secrets, handlers, and safe syntax/check runs.",
		Markdown: `## Core Workflow
` + "```bash" + `
ansible all -i inventories/prod/hosts.ini -m ping
ansible-playbook --syntax-check playbooks/site.yml
ansible-playbook --check -i inventories/prod/hosts.ini playbooks/site.yml
ansible-galaxy role init roles/nginx_vhost
ansible-vault encrypt group_vars/prod/vault.yml
` + "```" + `

## Idempotency Rules
- Prefer declarative modules (` + "`" + `package` + "`" + `, ` + "`" + `template` + "`" + `, ` + "`" + `lineinfile` + "`" + `, ` + "`" + `service` + "`" + `) over ` + "`" + `shell` + "`" + `/` + "`" + `command` + "`" + `.
- Trigger reloads via **handlers** so services only restart when config actually changes.
- Always run ` + "`" + `--check` + "`" + ` and ` + "`" + `--syntax-check` + "`" + ` in CI pipelines.`,
	},
	{
		ID:       "terraform-reference",
		Title:    "Terraform & IaC Engineering Playbook",
		Category: "IaC & DevOps",
		Level:    "advanced",
		ReadTime: "6 min",
		Summary:  "Master init/validate/plan/apply lifecycle, remote state locking, workspaces, modules, lifecycle guards, and drift.",
		Markdown: `## Standard Lifecycle
` + "```bash" + `
terraform init
terraform fmt -recursive
terraform validate
terraform workspace new staging
terraform plan -out=tfplan
terraform apply tfplan
terraform state list
` + "```" + `

## Production Guardrails
- Store ` + "`" + `terraform.tfstate` + "`" + ` remotely (S3 + DynamoDB lock, GCS, or Terraform Cloud) — never commit state to Git!
- Commit ` + "`" + `.terraform.lock.hcl` + "`" + ` to pin provider plugins.
- Mark secrets ` + "`" + `sensitive = true` + "`" + ` and protect prod DBs with ` + "`" + `lifecycle { prevent_destroy = true }` + "`" + `.`,
	},
	{
		ID:       "k8s-gitops-sre",
		Title:    "Docker, Kubernetes, GitOps & SRE Golden Signals",
		Category: "Cloud & SRE",
		Level:    "advanced",
		ReadTime: "7 min",
		Summary:  "Hardened containers, K8s probes/RBAC/NetPol, Helm & Argo CD/Flux GitOps, Prometheus alerts, and SRE SLOs/RPO/RTO.",
		Markdown: `## Container & K8s Security Essentials
- Always pin image tags (never ` + "`" + `:latest` + "`" + `) and run as non-root (` + "`" + `USER 1000` + "`" + `).
- Set ` + "`" + `readinessProbe` + "`" + ` (controls traffic routing) and ` + "`" + `livenessProbe` + "`" + ` (restarts hung pods).
- Enforce ` + "`" + `NetworkPolicy` + "`" + ` default-deny + least-privilege ` + "`" + `Role` + "`" + `/` + "`" + `RoleBinding` + "`" + `.
- Scan every image in CI with ` + "`" + `trivy image <img:tag>` + "`" + `.

## SRE Reliability Terms
| Term | Meaning |
|---|---|
| **Four Golden Signals** | Latency, Traffic, Errors, Saturation |
| **SLI / SLO** | Measured metric vs. reliability target (e.g. 99.95%) |
| **Error Budget** | ` + "`" + `100% - SLO` + "`" + ` (balances release speed vs. stability) |
| **RPO / RTO** | Max data loss (time) vs. max downtime to recover |
| **MTTA / MTTR** | Time to acknowledge vs. time to resolve incidents |`,
	},
}

func (s *Server) handleGuides(w http.ResponseWriter, _ *http.Request) {
	writeJSON(w, 200, map[string]any{"guides": builtInGuides})
}
