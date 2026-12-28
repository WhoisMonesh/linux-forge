```bash
grep -n 'LEGACY_DRIFT_ST051' /etc/zfs/conf.d/idx.conf
sed -i 's|LEGACY_DRIFT_ST051|tank/idx|g' /etc/zfs/conf.d/idx.conf
cat /etc/zfs/conf.d/idx.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/idx.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
