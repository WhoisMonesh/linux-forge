```bash
grep -n 'LEGACY_DRIFT_ST024' /etc/zfs/conf.d/core.conf
sed -i 's|LEGACY_DRIFT_ST024|tank/core|g' /etc/zfs/conf.d/core.conf
cat /etc/zfs/conf.d/core.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/core.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
