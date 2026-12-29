```bash
grep -n 'cn=old_entry' /etc/pam.d/custom-cron
sed -i 's|cn=old_entry|service: cron|g' /etc/pam.d/custom-cron
cat /etc/pam.d/custom-cron
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cron` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
