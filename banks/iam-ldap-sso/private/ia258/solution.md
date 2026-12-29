```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-batch
sed -i 's|cn=old_entry|service: batch|g' /etc/pam.d/custom-batch
cat /etc/pam.d/custom-batch
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-batch` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
