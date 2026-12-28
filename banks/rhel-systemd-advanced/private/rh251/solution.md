```bash
grep -n 'LEGACY_DRIFT_RH251' /etc/udev/rules.d/99-alert.rules
sed -i 's|LEGACY_DRIFT_RH251|ID_SERIAL}=="alert"|g' /etc/udev/rules.d/99-alert.rules
cat /etc/udev/rules.d/99-alert.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-alert.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
