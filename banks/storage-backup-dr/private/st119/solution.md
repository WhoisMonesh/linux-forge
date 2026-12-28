```bash
grep -n 'LEGACY_DRIFT_ST119' /etc/mdadm/conf.d/kiosk.conf
sed -i 's|LEGACY_DRIFT_ST119|/dev/md/kiosk|g' /etc/mdadm/conf.d/kiosk.conf
cat /etc/mdadm/conf.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/mdadm/conf.d/kiosk.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_ST119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
