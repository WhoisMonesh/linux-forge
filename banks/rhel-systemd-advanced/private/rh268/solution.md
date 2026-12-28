```bash
grep -n 'LEGACY_DRIFT_RH268' /etc/udev/rules.d/99-chat.rules
sed -i 's|LEGACY_DRIFT_RH268|ID_SERIAL}=="chat"|g' /etc/udev/rules.d/99-chat.rules
cat /etc/udev/rules.d/99-chat.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-chat.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
