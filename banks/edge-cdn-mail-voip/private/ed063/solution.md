```bash
grep -n 'old_relay_target' /etc/dovecot/conf.d/90-acct.conf
sed -i 's|old_relay_target|namespace acct|g' /etc/dovecot/conf.d/90-acct.conf
cat /etc/dovecot/conf.d/90-acct.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-acct.conf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
