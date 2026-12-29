```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-hr
sed -i 's|cn=old_entry|service: hr|g' /etc/pam.d/custom-hr
cat /etc/pam.d/custom-hr
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-hr` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
