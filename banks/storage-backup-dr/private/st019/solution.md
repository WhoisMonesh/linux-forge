```bash
grep -n 'LEGACY_DRIFT_ST019' /etc/zfs/conf.d/cert.conf
sed -i 's|LEGACY_DRIFT_ST019|tank/cert|g' /etc/zfs/conf.d/cert.conf
cat /etc/zfs/conf.d/cert.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/cert.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
