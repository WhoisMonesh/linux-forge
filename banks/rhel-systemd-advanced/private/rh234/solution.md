```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/hook.conf
sed -i 's|deprecated_unit_val|/run/hook|g' /etc/tmpfiles.d/hook.conf
cat /etc/tmpfiles.d/hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/hook.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
