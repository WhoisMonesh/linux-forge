```bash
grep -n 'LEGACY_DRIFT_ST014' /etc/zfs/conf.d/bus.conf
sed -i 's|LEGACY_DRIFT_ST014|tank/bus|g' /etc/zfs/conf.d/bus.conf
cat /etc/zfs/conf.d/bus.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/bus.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST014`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
