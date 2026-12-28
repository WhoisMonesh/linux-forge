```bash
grep -n 'LEGACY_DRIFT_RH276' /etc/udev/rules.d/99-db.rules
sed -i 's|LEGACY_DRIFT_RH276|ID_SERIAL}=="db"|g' /etc/udev/rules.d/99-db.rules
cat /etc/udev/rules.d/99-db.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-db.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH276`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
