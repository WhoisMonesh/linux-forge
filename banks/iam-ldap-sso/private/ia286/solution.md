```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-flag
sed -i 's|cn=old_entry|service: flag|g' /etc/pam.d/custom-flag
cat /etc/pam.d/custom-flag
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-flag` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
