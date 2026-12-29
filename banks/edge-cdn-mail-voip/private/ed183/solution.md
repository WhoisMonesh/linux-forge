```bash
grep -n 'old_relay_target' /etc/squid/conf.d/mail.conf
sed -i 's|old_relay_target|allow_mail|g' /etc/squid/conf.d/mail.conf
cat /etc/squid/conf.d/mail.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/mail.conf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
