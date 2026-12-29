```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/exp.conf
sed -i 's|deprecated_unit_val|/run/exp|g' /etc/tmpfiles.d/exp.conf
cat /etc/tmpfiles.d/exp.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/exp.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
