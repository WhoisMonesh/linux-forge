```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-dns
sed -i 's|cn=old_entry|service: dns|g' /etc/pam.d/custom-dns
cat /etc/pam.d/custom-dns
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-dns` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
