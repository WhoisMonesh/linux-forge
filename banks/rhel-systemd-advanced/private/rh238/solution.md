```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/img.conf
sed -i 's|deprecated_unit_val|/run/img|g' /etc/tmpfiles.d/img.conf
cat /etc/tmpfiles.d/img.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/img.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
