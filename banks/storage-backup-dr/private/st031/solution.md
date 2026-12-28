```bash
grep -n 'LEGACY_DRIFT_ST031' /etc/zfs/conf.d/edge.conf
sed -i 's|LEGACY_DRIFT_ST031|tank/edge|g' /etc/zfs/conf.d/edge.conf
cat /etc/zfs/conf.d/edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/edge.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
