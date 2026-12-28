```bash
grep -n 'LEGACY_DRIFT_ST026' /etc/zfs/conf.d/cron.conf
sed -i 's|LEGACY_DRIFT_ST026|tank/cron|g' /etc/zfs/conf.d/cron.conf
cat /etc/zfs/conf.d/cron.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/cron.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST026`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
