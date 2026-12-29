```bash
grep -n 'old_relay_target' /etc/dovecot/conf.d/90-hook.conf
sed -i 's|old_relay_target|namespace hook|g' /etc/dovecot/conf.d/90-hook.conf
cat /etc/dovecot/conf.d/90-hook.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-hook.conf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
