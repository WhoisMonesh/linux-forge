# Security Hardening Cheat Sheet
- `usermod -L -s /usr/sbin/nologin user`
- `ufw deny 23/tcp` · `chmod 0755 <suid-bin>`
- Place auditd watches in `/etc/audit/rules.d/*.rules`
