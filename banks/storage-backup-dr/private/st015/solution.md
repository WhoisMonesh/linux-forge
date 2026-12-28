```bash
grep -n 'LEGACY_DRIFT_ST015' /etc/zfs/conf.d/cache.conf
sed -i 's|LEGACY_DRIFT_ST015|tank/cache|g' /etc/zfs/conf.d/cache.conf
cat /etc/zfs/conf.d/cache.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/cache.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
