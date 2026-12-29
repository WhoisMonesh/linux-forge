```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/db.conf
sed -i 's|deprecated_unit_val|/run/db|g' /etc/tmpfiles.d/db.conf
cat /etc/tmpfiles.d/db.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/db.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
