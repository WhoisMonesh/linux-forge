```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-db
sed -i 's|cn=old_entry|service: db|g' /etc/pam.d/custom-db
cat /etc/pam.d/custom-db
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-db` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
