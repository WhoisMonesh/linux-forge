```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-log
sed -i 's|cn=old_entry|service: log|g' /etc/pam.d/custom-log
cat /etc/pam.d/custom-log
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-log` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
