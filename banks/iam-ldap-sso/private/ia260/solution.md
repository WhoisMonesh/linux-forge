```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-blob
sed -i 's|cn=old_entry|service: blob|g' /etc/pam.d/custom-blob
cat /etc/pam.d/custom-blob
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-blob` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
