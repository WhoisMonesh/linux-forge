```bash
grep -n 'LEGACY_DRIFT_ST010' /etc/zfs/conf.d/batch.conf
sed -i 's|LEGACY_DRIFT_ST010|tank/batch|g' /etc/zfs/conf.d/batch.conf
cat /etc/zfs/conf.d/batch.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/batch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
