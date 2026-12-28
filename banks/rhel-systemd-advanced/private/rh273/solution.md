```bash
grep -n 'LEGACY_DRIFT_RH273' /etc/udev/rules.d/99-crm.rules
sed -i 's|LEGACY_DRIFT_RH273|ID_SERIAL}=="crm"|g' /etc/udev/rules.d/99-crm.rules
cat /etc/udev/rules.d/99-crm.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-crm.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
