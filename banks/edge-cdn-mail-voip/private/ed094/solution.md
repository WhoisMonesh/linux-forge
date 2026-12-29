```bash
grep -n 'old_relay_target' /etc/dovecot/conf.d/90-etl.conf
sed -i 's|old_relay_target|namespace etl|g' /etc/dovecot/conf.d/90-etl.conf
cat /etc/dovecot/conf.d/90-etl.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-etl.conf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
