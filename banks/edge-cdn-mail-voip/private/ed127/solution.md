```bash
grep -n 'old_relay_target' /etc/squid/conf.d/alert.conf
sed -i 's|old_relay_target|allow_alert|g' /etc/squid/conf.d/alert.conf
cat /etc/squid/conf.d/alert.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/alert.conf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
