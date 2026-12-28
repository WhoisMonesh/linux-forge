```bash
grep -n 'LEGACY_DRIFT_ST054' /etc/zfs/conf.d/inv.conf
sed -i 's|LEGACY_DRIFT_ST054|tank/inv|g' /etc/zfs/conf.d/inv.conf
cat /etc/zfs/conf.d/inv.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/inv.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
