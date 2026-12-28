```bash
grep -n 'LEGACY_DRIFT_ST046' /etc/zfs/conf.d/gw.conf
sed -i 's|LEGACY_DRIFT_ST046|tank/gw|g' /etc/zfs/conf.d/gw.conf
cat /etc/zfs/conf.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/gw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST046`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
