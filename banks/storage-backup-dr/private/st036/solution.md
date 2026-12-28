```bash
grep -n 'LEGACY_DRIFT_ST036' /etc/zfs/conf.d/file.conf
sed -i 's|LEGACY_DRIFT_ST036|tank/file|g' /etc/zfs/conf.d/file.conf
cat /etc/zfs/conf.d/file.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/file.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
