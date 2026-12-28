```bash
grep -n 'LEGACY_DRIFT_ST013' /etc/zfs/conf.d/boot.conf
sed -i 's|LEGACY_DRIFT_ST013|tank/boot|g' /etc/zfs/conf.d/boot.conf
cat /etc/zfs/conf.d/boot.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/boot.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
