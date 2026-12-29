```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-auth
sed -i 's|cn=old_entry|service: auth|g' /etc/pam.d/custom-auth
cat /etc/pam.d/custom-auth
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-auth` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
