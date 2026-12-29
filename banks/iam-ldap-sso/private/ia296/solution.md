```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-hook
sed -i 's|cn=old_entry|service: hook|g' /etc/pam.d/custom-hook
cat /etc/pam.d/custom-hook
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-hook` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
