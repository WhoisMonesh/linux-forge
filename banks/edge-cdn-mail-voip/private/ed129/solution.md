```bash
grep -n 'old_relay_target' /etc/squid/conf.d/app.conf
sed -i 's|old_relay_target|allow_app|g' /etc/squid/conf.d/app.conf
cat /etc/squid/conf.d/app.conf
```

**Root cause & fix:** The pre-staged file `/etc/squid/conf.d/app.conf` contained a drifted/misconfigured value (`old_relay_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
