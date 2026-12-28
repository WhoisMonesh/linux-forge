```bash
grep -n 'LEGACY_DRIFT_ST034' /etc/zfs/conf.d/exp.conf
sed -i 's|LEGACY_DRIFT_ST034|tank/exp|g' /etc/zfs/conf.d/exp.conf
cat /etc/zfs/conf.d/exp.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/exp.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST034`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
