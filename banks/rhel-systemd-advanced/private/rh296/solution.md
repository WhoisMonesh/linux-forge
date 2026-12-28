```bash
grep -n 'LEGACY_DRIFT_RH296' /etc/udev/rules.d/99-hook.rules
sed -i 's|LEGACY_DRIFT_RH296|ID_SERIAL}=="hook"|g' /etc/udev/rules.d/99-hook.rules
cat /etc/udev/rules.d/99-hook.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-hook.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
