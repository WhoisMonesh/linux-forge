```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-cms
sed -i 's|cn=old_entry|service: cms|g' /etc/pam.d/custom-cms
cat /etc/pam.d/custom-cms
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cms` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
