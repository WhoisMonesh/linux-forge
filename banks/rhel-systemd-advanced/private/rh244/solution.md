```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/log.conf
sed -i 's|deprecated_unit_val|/run/log|g' /etc/tmpfiles.d/log.conf
cat /etc/tmpfiles.d/log.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/log.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
