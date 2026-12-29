```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/cdn.conf
sed -i 's|deprecated_unit_val|/run/cdn|g' /etc/tmpfiles.d/cdn.conf
cat /etc/tmpfiles.d/cdn.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cdn.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
