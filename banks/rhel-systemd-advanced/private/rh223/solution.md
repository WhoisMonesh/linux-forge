```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/fin.conf
sed -i 's|deprecated_unit_val|/run/fin|g' /etc/tmpfiles.d/fin.conf
cat /etc/tmpfiles.d/fin.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/fin.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
