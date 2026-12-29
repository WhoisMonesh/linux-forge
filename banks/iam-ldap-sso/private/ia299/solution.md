```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-idx
sed -i 's|cn=old_entry|service: idx|g' /etc/pam.d/custom-idx
cat /etc/pam.d/custom-idx
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-idx` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
