```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/file.conf
sed -i 's|deprecated_unit_val|/run/file|g' /etc/tmpfiles.d/file.conf
cat /etc/tmpfiles.d/file.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/file.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
