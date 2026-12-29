```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-fin
sed -i 's|cn=old_entry|service: fin|g' /etc/pam.d/custom-fin
cat /etc/pam.d/custom-fin
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-fin` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
