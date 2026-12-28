```bash
grep -n 'LEGACY_DRIFT_ST018' /etc/zfs/conf.d/cdn.conf
sed -i 's|LEGACY_DRIFT_ST018|tank/cdn|g' /etc/zfs/conf.d/cdn.conf
cat /etc/zfs/conf.d/cdn.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/cdn.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
