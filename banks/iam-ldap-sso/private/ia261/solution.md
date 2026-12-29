```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-boot
sed -i 's|cn=old_entry|service: boot|g' /etc/pam.d/custom-boot
cat /etc/pam.d/custom-boot
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-boot` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
