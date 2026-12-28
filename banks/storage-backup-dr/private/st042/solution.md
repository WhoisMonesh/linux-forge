```bash
grep -n 'LEGACY_DRIFT_ST042' /etc/zfs/conf.d/geo.conf
sed -i 's|LEGACY_DRIFT_ST042|tank/geo|g' /etc/zfs/conf.d/geo.conf
cat /etc/zfs/conf.d/geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/geo.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
