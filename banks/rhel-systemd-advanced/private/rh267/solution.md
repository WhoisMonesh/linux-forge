```bash
grep -n 'LEGACY_DRIFT_RH267' /etc/udev/rules.d/99-cert.rules
sed -i 's|LEGACY_DRIFT_RH267|ID_SERIAL}=="cert"|g' /etc/udev/rules.d/99-cert.rules
cat /etc/udev/rules.d/99-cert.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-cert.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
