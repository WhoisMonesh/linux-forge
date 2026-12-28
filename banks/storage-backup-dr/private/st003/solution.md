```bash
grep -n 'LEGACY_DRIFT_ST003' /etc/zfs/conf.d/alert.conf
sed -i 's|LEGACY_DRIFT_ST003|tank/alert|g' /etc/zfs/conf.d/alert.conf
cat /etc/zfs/conf.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/alert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
