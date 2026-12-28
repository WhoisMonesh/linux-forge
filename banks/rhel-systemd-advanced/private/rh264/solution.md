```bash
grep -n 'LEGACY_DRIFT_RH264' /etc/udev/rules.d/99-calc.rules
sed -i 's|LEGACY_DRIFT_RH264|ID_SERIAL}=="calc"|g' /etc/udev/rules.d/99-calc.rules
cat /etc/udev/rules.d/99-calc.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-calc.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
