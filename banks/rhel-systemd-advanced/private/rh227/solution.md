```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/fw.conf
sed -i 's|deprecated_unit_val|/run/fw|g' /etc/tmpfiles.d/fw.conf
cat /etc/tmpfiles.d/fw.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/fw.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
