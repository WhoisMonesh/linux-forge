```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-calc
sed -i 's|cn=old_entry|service: calc|g' /etc/pam.d/custom-calc
cat /etc/pam.d/custom-calc
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-calc` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
