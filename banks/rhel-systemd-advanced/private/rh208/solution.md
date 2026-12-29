```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/cli.conf
sed -i 's|deprecated_unit_val|/run/cli|g' /etc/tmpfiles.d/cli.conf
cat /etc/tmpfiles.d/cli.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/cli.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
