```bash
grep -n 'LEGACY_DRIFT_ST056' /etc/zfs/conf.d/key.conf
sed -i 's|LEGACY_DRIFT_ST056|tank/key|g' /etc/zfs/conf.d/key.conf
cat /etc/zfs/conf.d/key.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/key.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST056`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
