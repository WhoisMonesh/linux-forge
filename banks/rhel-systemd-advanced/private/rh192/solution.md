```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/arch.conf
sed -i 's|deprecated_unit_val|/run/arch|g' /etc/tmpfiles.d/arch.conf
cat /etc/tmpfiles.d/arch.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/arch.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
