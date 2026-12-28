```bash
grep -n 'LEGACY_DRIFT_ST009' /etc/zfs/conf.d/bak.conf
sed -i 's|LEGACY_DRIFT_ST009|tank/bak|g' /etc/zfs/conf.d/bak.conf
cat /etc/zfs/conf.d/bak.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/bak.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
