```bash
grep -n 'LEGACY_DRIFT_ST049' /etc/zfs/conf.d/hr.conf
sed -i 's|LEGACY_DRIFT_ST049|tank/hr|g' /etc/zfs/conf.d/hr.conf
cat /etc/zfs/conf.d/hr.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/hr.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
