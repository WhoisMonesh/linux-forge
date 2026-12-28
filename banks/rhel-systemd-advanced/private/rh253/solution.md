```bash
grep -n 'LEGACY_DRIFT_RH253' /etc/udev/rules.d/99-app.rules
sed -i 's|LEGACY_DRIFT_RH253|ID_SERIAL}=="app"|g' /etc/udev/rules.d/99-app.rules
cat /etc/udev/rules.d/99-app.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-app.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH253`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
