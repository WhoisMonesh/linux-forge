```bash
grep -n 'LEGACY_DRIFT_ST012' /etc/zfs/conf.d/blob.conf
sed -i 's|LEGACY_DRIFT_ST012|tank/blob|g' /etc/zfs/conf.d/blob.conf
cat /etc/zfs/conf.d/blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/blob.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
