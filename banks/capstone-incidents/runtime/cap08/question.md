# [SEV-1] Backup Pipeline: Script Perms + Systemd Timer + Config JSON

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Primary Node `{{.node}}`

Nightly backups stopped completing after a storage migration.

**Scope & Acceptance Criteria:**
1. Make `/usr/local/bin/nightly-backup.sh` executable (`+x`).
2. Update `/etc/systemd/system/nightly-backup.timer` so `OnCalendar=daily`.
3. Update `/opt/backup/config.json` so `enabled` is `true` and `retentionDays` is `30`.
