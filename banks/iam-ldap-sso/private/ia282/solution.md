```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-exp
sed -i 's|cn=old_entry|service: exp|g' /etc/pam.d/custom-exp
cat /etc/pam.d/custom-exp
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-exp` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
