```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-chat
sed -i 's|cn=old_entry|service: chat|g' /etc/pam.d/custom-chat
cat /etc/pam.d/custom-chat
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-chat` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
