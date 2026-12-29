**Where to look:** Inspect `/usr/local/bin/nightly-backup.sh`, `/etc/systemd/system/nightly-backup.timer`, and `/opt/backup/config.json`.

---

**How to inspect:** Run `ls -la /usr/local/bin/nightly-backup.sh`, `cat /etc/systemd/system/nightly-backup.timer`, and `cat /opt/backup/config.json`.

---

**Fix strategy:** `chmod +x` the script, change `OnCalendar=yearly` → `daily`, and set `"enabled": true` / `"retentionDays": 30`.
