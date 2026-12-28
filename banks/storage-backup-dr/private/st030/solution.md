```bash
grep -n 'LEGACY_DRIFT_ST030' /etc/zfs/conf.d/docs.conf
sed -i 's|LEGACY_DRIFT_ST030|tank/docs|g' /etc/zfs/conf.d/docs.conf
cat /etc/zfs/conf.d/docs.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/docs.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
