```bash
grep -n 'LEGACY_DRIFT_ST023' /etc/zfs/conf.d/cms.conf
sed -i 's|LEGACY_DRIFT_ST023|tank/cms|g' /etc/zfs/conf.d/cms.conf
cat /etc/zfs/conf.d/cms.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/cms.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST023`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
