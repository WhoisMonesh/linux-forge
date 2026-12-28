```bash
grep -n 'LEGACY_DRIFT_RH275' /etc/udev/rules.d/99-data.rules
sed -i 's|LEGACY_DRIFT_RH275|ID_SERIAL}=="data"|g' /etc/udev/rules.d/99-data.rules
cat /etc/udev/rules.d/99-data.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-data.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
