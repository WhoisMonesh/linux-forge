```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-kiosk
sed -i 's|cn=old_entry|service: kiosk|g' /etc/pam.d/custom-kiosk
cat /etc/pam.d/custom-kiosk
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-kiosk` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
