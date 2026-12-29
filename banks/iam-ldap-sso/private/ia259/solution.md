```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-bill
sed -i 's|cn=old_entry|service: bill|g' /etc/pam.d/custom-bill
cat /etc/pam.d/custom-bill
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-bill` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
