```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/bus.conf
sed -i 's|deprecated_unit_val|/run/bus|g' /etc/tmpfiles.d/bus.conf
cat /etc/tmpfiles.d/bus.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/bus.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
