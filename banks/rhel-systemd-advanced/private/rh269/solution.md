```bash
grep -n 'LEGACY_DRIFT_RH269' /etc/udev/rules.d/99-ci.rules
sed -i 's|LEGACY_DRIFT_RH269|ID_SERIAL}=="ci"|g' /etc/udev/rules.d/99-ci.rules
cat /etc/udev/rules.d/99-ci.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-ci.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
