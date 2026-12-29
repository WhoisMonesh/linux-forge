```bash
grep -n 'deprecated_unit_val' /etc/udev/rules.d/99-edge.rules
sed -i 's|deprecated_unit_val|ID_SERIAL}=="edge"|g' /etc/udev/rules.d/99-edge.rules
cat /etc/udev/rules.d/99-edge.rules
```

**Root cause & fix:** The pre-staged file `/etc/udev/rules.d/99-edge.rules` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
