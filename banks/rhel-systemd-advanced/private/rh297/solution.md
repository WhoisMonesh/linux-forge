```bash
grep -n 'LEGACY_DRIFT_RH297' /etc/udev/rules.d/99-hr.rules
sed -i 's|LEGACY_DRIFT_RH297|ID_SERIAL}=="hr"|g' /etc/udev/rules.d/99-hr.rules
cat /etc/udev/rules.d/99-hr.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-hr.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
