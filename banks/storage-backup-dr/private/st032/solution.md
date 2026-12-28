```bash
grep -n 'LEGACY_DRIFT_ST032' /etc/zfs/conf.d/etl.conf
sed -i 's|LEGACY_DRIFT_ST032|tank/etl|g' /etc/zfs/conf.d/etl.conf
cat /etc/zfs/conf.d/etl.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/etl.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
