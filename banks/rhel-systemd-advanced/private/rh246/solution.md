```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/map.conf
sed -i 's|deprecated_unit_val|/run/map|g' /etc/tmpfiles.d/map.conf
cat /etc/tmpfiles.d/map.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/map.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
