```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/blob.conf
sed -i 's|deprecated_unit_val|/run/blob|g' /etc/tmpfiles.d/blob.conf
cat /etc/tmpfiles.d/blob.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/blob.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
