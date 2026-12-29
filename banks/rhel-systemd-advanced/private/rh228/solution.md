```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/geo.conf
sed -i 's|deprecated_unit_val|/run/geo|g' /etc/tmpfiles.d/geo.conf
cat /etc/tmpfiles.d/geo.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/geo.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
