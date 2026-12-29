```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-form
sed -i 's|cn=old_entry|service: form|g' /etc/pam.d/custom-form
cat /etc/pam.d/custom-form
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-form` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
