```bash
grep -n 'LEGACY_DRIFT_RH252' /etc/udev/rules.d/99-api.rules
sed -i 's|LEGACY_DRIFT_RH252|ID_SERIAL}=="api"|g' /etc/udev/rules.d/99-api.rules
cat /etc/udev/rules.d/99-api.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-api.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
