```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-cache
sed -i 's|cn=old_entry|service: cache|g' /etc/pam.d/custom-cache
cat /etc/pam.d/custom-cache
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cache` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
