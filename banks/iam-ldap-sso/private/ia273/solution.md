```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-crm
sed -i 's|cn=old_entry|service: crm|g' /etc/pam.d/custom-crm
cat /etc/pam.d/custom-crm
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-crm` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
