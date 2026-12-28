```bash
grep -n 'LEGACY_DRIFT_RH181' /etc/systemd/system/app-kiosk.slice
sed -i 's|LEGACY_DRIFT_RH181|Description=Slice kiosk|g' /etc/systemd/system/app-kiosk.slice
cat /etc/systemd/system/app-kiosk.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-kiosk.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
