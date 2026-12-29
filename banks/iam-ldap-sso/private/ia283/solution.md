```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-fed
sed -i 's|cn=old_entry|service: fed|g' /etc/pam.d/custom-fed
cat /etc/pam.d/custom-fed
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-fed` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
