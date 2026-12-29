```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-core
sed -i 's|cn=old_entry|service: core|g' /etc/pam.d/custom-core
cat /etc/pam.d/custom-core
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-core` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
