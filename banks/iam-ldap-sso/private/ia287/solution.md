```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-flow
sed -i 's|cn=old_entry|service: flow|g' /etc/pam.d/custom-flow
cat /etc/pam.d/custom-flow
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-flow` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
