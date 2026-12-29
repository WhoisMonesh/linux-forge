```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-ha
sed -i 's|cn=old_entry|service: ha|g' /etc/pam.d/custom-ha
cat /etc/pam.d/custom-ha
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-ha` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
