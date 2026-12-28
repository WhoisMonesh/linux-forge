```bash
grep -n 'LEGACY_DRIFT_ST016' /etc/zfs/conf.d/calc.conf
sed -i 's|LEGACY_DRIFT_ST016|tank/calc|g' /etc/zfs/conf.d/calc.conf
cat /etc/zfs/conf.d/calc.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/calc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
