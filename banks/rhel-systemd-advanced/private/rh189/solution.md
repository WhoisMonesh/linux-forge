```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/alert.conf
sed -i 's|deprecated_unit_val|/run/alert|g' /etc/tmpfiles.d/alert.conf
cat /etc/tmpfiles.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/alert.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
