```bash
grep -n 'LEGACY_DRIFT_RH288' /etc/udev/rules.d/99-form.rules
sed -i 's|LEGACY_DRIFT_RH288|ID_SERIAL}=="form"|g' /etc/udev/rules.d/99-form.rules
cat /etc/udev/rules.d/99-form.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-form.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
