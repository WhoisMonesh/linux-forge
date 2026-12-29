```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/batch.conf
sed -i 's|deprecated_unit_val|/run/batch|g' /etc/tmpfiles.d/batch.conf
cat /etc/tmpfiles.d/batch.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/batch.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
