```bash
grep -n 'LEGACY_DRIFT_ST057' /etc/zfs/conf.d/kiosk.conf
sed -i 's|LEGACY_DRIFT_ST057|tank/kiosk|g' /etc/zfs/conf.d/kiosk.conf
cat /etc/zfs/conf.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/zfs/conf.d/kiosk.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
