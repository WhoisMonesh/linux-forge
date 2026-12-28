```bash
grep -n 'LEGACY_DRIFT_ST006' /etc/zfs/conf.d/arch.conf
sed -i 's|LEGACY_DRIFT_ST006|tank/arch|g' /etc/zfs/conf.d/arch.conf
cat /etc/zfs/conf.d/arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/arch.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
