```bash
grep -n 'LEGACY_DRIFT_ST062' /etc/zfs/conf.d/meta.conf
sed -i 's|LEGACY_DRIFT_ST062|tank/meta|g' /etc/zfs/conf.d/meta.conf
cat /etc/zfs/conf.d/meta.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/meta.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
