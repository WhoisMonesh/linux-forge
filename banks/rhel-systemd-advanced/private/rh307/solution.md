```bash
grep -n 'LEGACY_DRIFT_RH307' /etc/udev/rules.d/99-mail.rules
sed -i 's|LEGACY_DRIFT_RH307|ID_SERIAL}=="mail"|g' /etc/udev/rules.d/99-mail.rules
cat /etc/udev/rules.d/99-mail.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-mail.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH307`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
