```bash
grep -n 'LEGACY_DRIFT_RH300' /etc/udev/rules.d/99-img.rules
sed -i 's|LEGACY_DRIFT_RH300|ID_SERIAL}=="img"|g' /etc/udev/rules.d/99-img.rules
cat /etc/udev/rules.d/99-img.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-img.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
