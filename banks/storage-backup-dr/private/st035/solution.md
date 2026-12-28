```bash
grep -n 'LEGACY_DRIFT_ST035' /etc/zfs/conf.d/fed.conf
sed -i 's|LEGACY_DRIFT_ST035|tank/fed|g' /etc/zfs/conf.d/fed.conf
cat /etc/zfs/conf.d/fed.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/fed.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
