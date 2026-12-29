```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-cli
sed -i 's|cn=old_entry|service: cli|g' /etc/pam.d/custom-cli
cat /etc/pam.d/custom-cli
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cli` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
