```bash
grep -n 'LEGACY_DRIFT_ST025' /etc/zfs/conf.d/crm.conf
sed -i 's|LEGACY_DRIFT_ST025|tank/crm|g' /etc/zfs/conf.d/crm.conf
cat /etc/zfs/conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
