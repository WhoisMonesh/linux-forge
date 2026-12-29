```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-mail
sed -i 's|cn=old_entry|service: mail|g' /etc/pam.d/custom-mail
cat /etc/pam.d/custom-mail
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-mail` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
