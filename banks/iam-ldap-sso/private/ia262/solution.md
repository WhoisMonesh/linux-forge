```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-bus
sed -i 's|cn=old_entry|service: bus|g' /etc/pam.d/custom-bus
cat /etc/pam.d/custom-bus
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-bus` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
