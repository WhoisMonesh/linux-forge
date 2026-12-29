```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-adm
sed -i 's|cn=old_entry|service: adm|g' /etc/pam.d/custom-adm
cat /etc/pam.d/custom-adm
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-adm` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
