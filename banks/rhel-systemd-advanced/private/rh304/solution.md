```bash
grep -n 'LEGACY_DRIFT_RH304' /etc/udev/rules.d/99-key.rules
sed -i 's|LEGACY_DRIFT_RH304|ID_SERIAL}=="key"|g' /etc/udev/rules.d/99-key.rules
cat /etc/udev/rules.d/99-key.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-key.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH304`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
