```bash
grep -n 'STALE_ADDR_AP119' /etc/apache2/conf-available/proxy-orders.conf
sed -i 's|STALE_ADDR_AP119|127.0.0.1:9258/orders|g' /etc/apache2/conf-available/proxy-orders.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-orders.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
