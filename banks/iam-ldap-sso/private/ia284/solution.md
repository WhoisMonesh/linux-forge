```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-file
sed -i 's|cn=old_entry|service: file|g' /etc/pam.d/custom-file
cat /etc/pam.d/custom-file
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-file` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
