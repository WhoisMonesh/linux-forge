```bash
grep -n 'LEGACY_DRIFT_ST005' /etc/zfs/conf.d/app.conf
sed -i 's|LEGACY_DRIFT_ST005|tank/app|g' /etc/zfs/conf.d/app.conf
cat /etc/zfs/conf.d/app.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/app.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
