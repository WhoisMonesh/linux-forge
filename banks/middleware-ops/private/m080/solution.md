```bash
grep -n 'LEGACY_DRIFT_M080' /etc/systemd/journald.conf.d/retention.conf
sed -i 's|LEGACY_DRIFT_M080|MaxRetentionSec=14day|g' /etc/systemd/journald.conf.d/retention.conf
cat /etc/systemd/journald.conf.d/retention.conf
```

**Root cause & fix:** The pre-staged file `/etc/systemd/journald.conf.d/retention.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
