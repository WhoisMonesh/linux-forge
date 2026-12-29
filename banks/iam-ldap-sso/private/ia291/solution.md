```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-git
sed -i 's|cn=old_entry|service: git|g' /etc/pam.d/custom-git
cat /etc/pam.d/custom-git
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-git` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
