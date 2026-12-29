```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-arch
sed -i 's|cn=old_entry|service: arch|g' /etc/pam.d/custom-arch
cat /etc/pam.d/custom-arch
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-arch` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
