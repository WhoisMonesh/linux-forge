```bash
grep -n 'LEGACY_DRIFT_RH280' /etc/udev/rules.d/99-etl.rules
sed -i 's|LEGACY_DRIFT_RH280|ID_SERIAL}=="etl"|g' /etc/udev/rules.d/99-etl.rules
cat /etc/udev/rules.d/99-etl.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-etl.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH280`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
