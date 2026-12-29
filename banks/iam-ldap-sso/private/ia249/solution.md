```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-acct
sed -i 's|cn=old_entry|service: acct|g' /etc/pam.d/custom-acct
cat /etc/pam.d/custom-acct
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-acct` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
