```bash
grep -n 'LEGACY_DRIFT_RH282' /etc/udev/rules.d/99-exp.rules
sed -i 's|LEGACY_DRIFT_RH282|ID_SERIAL}=="exp"|g' /etc/udev/rules.d/99-exp.rules
cat /etc/udev/rules.d/99-exp.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-exp.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
