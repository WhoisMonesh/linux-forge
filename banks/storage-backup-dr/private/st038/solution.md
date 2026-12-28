```bash
grep -n 'LEGACY_DRIFT_ST038' /etc/zfs/conf.d/flag.conf
sed -i 's|LEGACY_DRIFT_ST038|tank/flag|g' /etc/zfs/conf.d/flag.conf
cat /etc/zfs/conf.d/flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/flag.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
