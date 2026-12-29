```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-evt
sed -i 's|cn=old_entry|service: evt|g' /etc/pam.d/custom-evt
cat /etc/pam.d/custom-evt
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-evt` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
