```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/flag.conf
sed -i 's|deprecated_unit_val|/run/flag|g' /etc/tmpfiles.d/flag.conf
cat /etc/tmpfiles.d/flag.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/flag.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
