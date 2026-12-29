# [SEV-1] Bastion Security Lockdown: SSH + Sudoers + UFW

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Security review flagged critical remote-access gaps on the jump host.

**Scope & Acceptance Criteria:**
1. Harden `/etc/ssh/sshd_config.d/99-hardening.conf`: set `PermitRootLogin no` and `PasswordAuthentication no`.
2. Lock down `/etc/sudoers.d/ops-ci` permissions to `0440`.
3. Enable `ufw` firewall with `22/tcp` allowed.
