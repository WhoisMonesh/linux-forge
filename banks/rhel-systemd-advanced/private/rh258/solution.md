```bash
grep -n 'LEGACY_DRIFT_RH258' /etc/udev/rules.d/99-batch.rules
sed -i 's|LEGACY_DRIFT_RH258|ID_SERIAL}=="batch"|g' /etc/udev/rules.d/99-batch.rules
cat /etc/udev/rules.d/99-batch.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-batch.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
