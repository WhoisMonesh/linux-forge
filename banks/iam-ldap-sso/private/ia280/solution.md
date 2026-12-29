```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-etl
sed -i 's|cn=old_entry|service: etl|g' /etc/pam.d/custom-etl
cat /etc/pam.d/custom-etl
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-etl` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
