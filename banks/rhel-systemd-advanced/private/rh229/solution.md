```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/git.conf
sed -i 's|deprecated_unit_val|/run/git|g' /etc/tmpfiles.d/git.conf
cat /etc/tmpfiles.d/git.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/git.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
