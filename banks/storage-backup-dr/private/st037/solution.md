```bash
grep -n 'LEGACY_DRIFT_ST037' /etc/zfs/conf.d/fin.conf
sed -i 's|LEGACY_DRIFT_ST037|tank/fin|g' /etc/zfs/conf.d/fin.conf
cat /etc/zfs/conf.d/fin.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/fin.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
