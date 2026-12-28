```bash
grep -n 'LEGACY_DRIFT_ST052' /etc/zfs/conf.d/img.conf
sed -i 's|LEGACY_DRIFT_ST052|tank/img|g' /etc/zfs/conf.d/img.conf
cat /etc/zfs/conf.d/img.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/img.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST052`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
