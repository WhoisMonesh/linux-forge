```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/hr.conf
sed -i 's|deprecated_unit_val|/run/hr|g' /etc/tmpfiles.d/hr.conf
cat /etc/tmpfiles.d/hr.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/hr.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
