```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-job
sed -i 's|cn=old_entry|service: job|g' /etc/pam.d/custom-job
cat /etc/pam.d/custom-job
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-job` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
