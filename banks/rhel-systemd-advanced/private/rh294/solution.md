```bash
grep -n 'LEGACY_DRIFT_RH294' /etc/udev/rules.d/99-gw.rules
sed -i 's|LEGACY_DRIFT_RH294|ID_SERIAL}=="gw"|g' /etc/udev/rules.d/99-gw.rules
cat /etc/udev/rules.d/99-gw.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-gw.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
