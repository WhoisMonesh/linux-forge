```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-fw
sed -i 's|cn=old_entry|service: fw|g' /etc/pam.d/custom-fw
cat /etc/pam.d/custom-fw
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-fw` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
