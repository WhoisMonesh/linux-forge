```bash
grep -n 'LEGACY_DRIFT_RH305' /etc/udev/rules.d/99-kiosk.rules
sed -i 's|LEGACY_DRIFT_RH305|ID_SERIAL}=="kiosk"|g' /etc/udev/rules.d/99-kiosk.rules
cat /etc/udev/rules.d/99-kiosk.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-kiosk.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH305`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
