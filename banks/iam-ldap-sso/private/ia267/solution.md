```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-cert
sed -i 's|cn=old_entry|service: cert|g' /etc/pam.d/custom-cert
cat /etc/pam.d/custom-cert
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cert` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
