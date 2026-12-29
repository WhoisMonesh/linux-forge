```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-app
sed -i 's|cn=old_entry|service: app|g' /etc/pam.d/custom-app
cat /etc/pam.d/custom-app
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-app` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
