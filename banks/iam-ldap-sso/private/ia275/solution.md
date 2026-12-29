```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-data
sed -i 's|cn=old_entry|service: data|g' /etc/pam.d/custom-data
cat /etc/pam.d/custom-data
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-data` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
