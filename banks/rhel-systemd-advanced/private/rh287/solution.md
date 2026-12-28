```bash
grep -n 'LEGACY_DRIFT_RH287' /etc/udev/rules.d/99-flow.rules
sed -i 's|LEGACY_DRIFT_RH287|ID_SERIAL}=="flow"|g' /etc/udev/rules.d/99-flow.rules
cat /etc/udev/rules.d/99-flow.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-flow.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
