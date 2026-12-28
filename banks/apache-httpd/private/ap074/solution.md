```bash
grep -n 'STALE_ADDR_AP074' /etc/apache2/conf-available/proxy-chat.conf
sed -i 's|STALE_ADDR_AP074|127.0.0.1:9213/chat|g' /etc/apache2/conf-available/proxy-chat.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-chat.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
