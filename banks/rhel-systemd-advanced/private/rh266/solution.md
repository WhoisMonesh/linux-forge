```bash
grep -n 'LEGACY_DRIFT_RH266' /etc/udev/rules.d/99-cdn.rules
sed -i 's|LEGACY_DRIFT_RH266|ID_SERIAL}=="cdn"|g' /etc/udev/rules.d/99-cdn.rules
cat /etc/udev/rules.d/99-cdn.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-cdn.rules` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
