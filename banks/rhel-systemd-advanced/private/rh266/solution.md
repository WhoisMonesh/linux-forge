```bash
grep -n 'deprecated_unit_val' /etc/udev/rules.d/99-cdn.rules
sed -i 's|deprecated_unit_val|ID_SERIAL}=="cdn"|g' /etc/udev/rules.d/99-cdn.rules
cat /etc/udev/rules.d/99-cdn.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-cdn.rules` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
