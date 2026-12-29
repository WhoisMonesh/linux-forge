```bash
grep -n 'old_relay_target' /etc/dovecot/conf.d/90-edge.conf
sed -i 's|old_relay_target|namespace edge|g' /etc/dovecot/conf.d/90-edge.conf
cat /etc/dovecot/conf.d/90-edge.conf
```

**Root cause & fix:** The pre-staged file `/etc/dovecot/conf.d/90-edge.conf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
