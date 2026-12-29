```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-alert
sed -i 's|cn=old_entry|service: alert|g' /etc/pam.d/custom-alert
cat /etc/pam.d/custom-alert
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-alert` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
