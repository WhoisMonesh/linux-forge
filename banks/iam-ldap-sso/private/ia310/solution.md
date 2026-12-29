```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-meta
sed -i 's|cn=old_entry|service: meta|g' /etc/pam.d/custom-meta
cat /etc/pam.d/custom-meta
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-meta` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
