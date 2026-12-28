```bash
grep -n 'LEGACY_DRIFT_RH256' /etc/udev/rules.d/99-auto.rules
sed -i 's|LEGACY_DRIFT_RH256|ID_SERIAL}=="auto"|g' /etc/udev/rules.d/99-auto.rules
cat /etc/udev/rules.d/99-auto.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-auto.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
