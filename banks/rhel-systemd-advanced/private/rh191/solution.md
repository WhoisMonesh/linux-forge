```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/app.conf
sed -i 's|deprecated_unit_val|/run/app|g' /etc/tmpfiles.d/app.conf
cat /etc/tmpfiles.d/app.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/app.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
