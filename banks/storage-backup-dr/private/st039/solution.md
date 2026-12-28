```bash
grep -n 'LEGACY_DRIFT_ST039' /etc/zfs/conf.d/flow.conf
sed -i 's|LEGACY_DRIFT_ST039|tank/flow|g' /etc/zfs/conf.d/flow.conf
cat /etc/zfs/conf.d/flow.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/flow.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST039`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
