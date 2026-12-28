```bash
grep -n 'LEGACY_DRIFT_ST004' /etc/zfs/conf.d/api.conf
sed -i 's|LEGACY_DRIFT_ST004|tank/api|g' /etc/zfs/conf.d/api.conf
cat /etc/zfs/conf.d/api.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/api.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
