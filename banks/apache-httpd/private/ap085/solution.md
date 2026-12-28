```bash
grep -n 'STALE_ADDR_AP085' /etc/apache2/conf-available/proxy-events.conf
sed -i 's|STALE_ADDR_AP085|127.0.0.1:9224/events|g' /etc/apache2/conf-available/proxy-events.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-events.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
