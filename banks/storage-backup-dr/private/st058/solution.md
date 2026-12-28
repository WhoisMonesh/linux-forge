```bash
grep -n 'LEGACY_DRIFT_ST058' /etc/zfs/conf.d/log.conf
sed -i 's|LEGACY_DRIFT_ST058|tank/log|g' /etc/zfs/conf.d/log.conf
cat /etc/zfs/conf.d/log.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/log.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
