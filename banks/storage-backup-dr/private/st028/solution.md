```bash
grep -n 'LEGACY_DRIFT_ST028' /etc/zfs/conf.d/db.conf
sed -i 's|LEGACY_DRIFT_ST028|tank/db|g' /etc/zfs/conf.d/db.conf
cat /etc/zfs/conf.d/db.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/db.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
