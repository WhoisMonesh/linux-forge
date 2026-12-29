```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-docs
sed -i 's|cn=old_entry|service: docs|g' /etc/pam.d/custom-docs
cat /etc/pam.d/custom-docs
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-docs` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
