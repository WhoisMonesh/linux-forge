```bash
grep -n 'LEGACY_DRIFT_RH308' /etc/udev/rules.d/99-map.rules
sed -i 's|LEGACY_DRIFT_RH308|ID_SERIAL}=="map"|g' /etc/udev/rules.d/99-map.rules
cat /etc/udev/rules.d/99-map.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-map.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH308`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
