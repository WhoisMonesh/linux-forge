```bash
grep -n 'deprecated_unit_val' /etc/tmpfiles.d/acct.conf
sed -i 's|deprecated_unit_val|/run/acct|g' /etc/tmpfiles.d/acct.conf
cat /etc/tmpfiles.d/acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/acct.conf` contained a drifted/misconfigured value (`deprecated_unit_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
