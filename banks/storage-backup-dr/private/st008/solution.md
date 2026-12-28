```bash
grep -n 'LEGACY_DRIFT_ST008' /etc/zfs/conf.d/auto.conf
sed -i 's|LEGACY_DRIFT_ST008|tank/auto|g' /etc/zfs/conf.d/auto.conf
cat /etc/zfs/conf.d/auto.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/auto.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
