```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/evt.conf
sed -i 's|deprecated_unit_val|/run/evt|g' /etc/tmpfiles.d/evt.conf
cat /etc/tmpfiles.d/evt.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/evt.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
