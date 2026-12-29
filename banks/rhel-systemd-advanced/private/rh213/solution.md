```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/data.conf
sed -i 's|deprecated_unit_val|/run/data|g' /etc/tmpfiles.d/data.conf
cat /etc/tmpfiles.d/data.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/data.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
