```bash
grep -n 'LEGACY_DRIFT_RH119' /etc/systemd/system/watch-kiosk.path
sed -i 's|LEGACY_DRIFT_RH119|PathChanged=/opt/watch/kiosk|g' /etc/systemd/system/watch-kiosk.path
cat /etc/systemd/system/watch-kiosk.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-kiosk.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
