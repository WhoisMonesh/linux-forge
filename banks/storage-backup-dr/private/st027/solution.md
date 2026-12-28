```bash
grep -n 'LEGACY_DRIFT_ST027' /etc/zfs/conf.d/data.conf
sed -i 's|LEGACY_DRIFT_ST027|tank/data|g' /etc/zfs/conf.d/data.conf
cat /etc/zfs/conf.d/data.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/data.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
