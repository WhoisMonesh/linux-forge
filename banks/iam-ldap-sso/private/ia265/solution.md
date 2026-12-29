```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-cart
sed -i 's|cn=old_entry|service: cart|g' /etc/pam.d/custom-cart
cat /etc/pam.d/custom-cart
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cart` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
