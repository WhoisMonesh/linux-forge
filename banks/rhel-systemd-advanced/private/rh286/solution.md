```bash
grep -n 'LEGACY_DRIFT_RH286' /etc/udev/rules.d/99-flag.rules
sed -i 's|LEGACY_DRIFT_RH286|ID_SERIAL}=="flag"|g' /etc/udev/rules.d/99-flag.rules
cat /etc/udev/rules.d/99-flag.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-flag.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
