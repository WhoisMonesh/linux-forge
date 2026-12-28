```bash
grep -n 'LEGACY_DRIFT_RH281' /etc/udev/rules.d/99-evt.rules
sed -i 's|LEGACY_DRIFT_RH281|ID_SERIAL}=="evt"|g' /etc/udev/rules.d/99-evt.rules
cat /etc/udev/rules.d/99-evt.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-evt.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH281`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
