```bash
grep -n 'LEGACY_DRIFT_ST053' /etc/zfs/conf.d/ing.conf
sed -i 's|LEGACY_DRIFT_ST053|tank/ing|g' /etc/zfs/conf.d/ing.conf
cat /etc/zfs/conf.d/ing.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/ing.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
