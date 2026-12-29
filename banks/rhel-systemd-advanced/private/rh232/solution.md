```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/gw.conf
sed -i 's|deprecated_unit_val|/run/gw|g' /etc/tmpfiles.d/gw.conf
cat /etc/tmpfiles.d/gw.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/gw.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
