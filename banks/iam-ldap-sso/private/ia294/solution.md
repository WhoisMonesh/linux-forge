```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-gw
sed -i 's|cn=old_entry|service: gw|g' /etc/pam.d/custom-gw
cat /etc/pam.d/custom-gw
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-gw` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
