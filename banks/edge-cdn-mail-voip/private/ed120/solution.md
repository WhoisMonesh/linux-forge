```bash
grep -n 'old_relay_target' /etc/dovecot/conf.d/90-log.conf
sed -i 's|old_relay_target|namespace log|g' /etc/dovecot/conf.d/90-log.conf
cat /etc/dovecot/conf.d/90-log.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-log.conf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
