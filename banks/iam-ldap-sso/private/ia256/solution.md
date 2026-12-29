```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-auto
sed -i 's|cn=old_entry|service: auto|g' /etc/pam.d/custom-auto
cat /etc/pam.d/custom-auto
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-auto` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
