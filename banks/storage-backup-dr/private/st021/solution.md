```bash
grep -n 'LEGACY_DRIFT_ST021' /etc/zfs/conf.d/ci.conf
sed -i 's|LEGACY_DRIFT_ST021|tank/ci|g' /etc/zfs/conf.d/ci.conf
cat /etc/zfs/conf.d/ci.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/ci.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
