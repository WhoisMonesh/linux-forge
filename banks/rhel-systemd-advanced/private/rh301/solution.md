```bash
grep -n 'LEGACY_DRIFT_RH301' /etc/udev/rules.d/99-ing.rules
sed -i 's|LEGACY_DRIFT_RH301|ID_SERIAL}=="ing"|g' /etc/udev/rules.d/99-ing.rules
cat /etc/udev/rules.d/99-ing.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-ing.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH301`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
