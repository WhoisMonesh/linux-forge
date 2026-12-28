```bash
grep -n 'LEGACY_DRIFT_ST048' /etc/zfs/conf.d/hook.conf
sed -i 's|LEGACY_DRIFT_ST048|tank/hook|g' /etc/zfs/conf.d/hook.conf
cat /etc/zfs/conf.d/hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/hook.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST048`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
