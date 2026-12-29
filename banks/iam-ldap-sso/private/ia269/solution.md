```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-ci
sed -i 's|cn=old_entry|service: ci|g' /etc/pam.d/custom-ci
cat /etc/pam.d/custom-ci
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-ci` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
