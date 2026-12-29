```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-api
sed -i 's|cn=old_entry|service: api|g' /etc/pam.d/custom-api
cat /etc/pam.d/custom-api
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-api` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
