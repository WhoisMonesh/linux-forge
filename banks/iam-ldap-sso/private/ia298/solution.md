```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-iam
sed -i 's|cn=old_entry|service: iam|g' /etc/pam.d/custom-iam
cat /etc/pam.d/custom-iam
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-iam` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
