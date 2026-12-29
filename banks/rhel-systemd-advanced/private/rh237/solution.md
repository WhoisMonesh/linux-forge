```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/idx.conf
sed -i 's|deprecated_unit_val|/run/idx|g' /etc/tmpfiles.d/idx.conf
cat /etc/tmpfiles.d/idx.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/idx.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
