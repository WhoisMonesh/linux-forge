```bash
grep -n 'LEGACY_DRIFT_RH284' /etc/udev/rules.d/99-file.rules
sed -i 's|LEGACY_DRIFT_RH284|ID_SERIAL}=="file"|g' /etc/udev/rules.d/99-file.rules
cat /etc/udev/rules.d/99-file.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-file.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
