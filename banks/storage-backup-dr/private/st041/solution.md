```bash
grep -n 'LEGACY_DRIFT_ST041' /etc/zfs/conf.d/fw.conf
sed -i 's|LEGACY_DRIFT_ST041|tank/fw|g' /etc/zfs/conf.d/fw.conf
cat /etc/zfs/conf.d/fw.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/fw.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
