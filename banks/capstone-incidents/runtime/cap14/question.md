# [SEV-1] Disk Exhaustion: Logrotate Storm + Mount Option + Cleanup

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Root disk hit 98% after log compression was disabled and an emergency mount option stayed read-only.

**Scope & Acceptance Criteria:**
1. Fix `/etc/logrotate.d/webapp` so `rotate 14` and `compress` are enabled (replace `nocompress` and `rotate 999`).
2. Update `/etc/fstab` entry for `/srv/data` from `ro,noexec` to `defaults,noatime`.
