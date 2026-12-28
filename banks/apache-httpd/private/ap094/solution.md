```bash
grep -n 'STALE_ADDR_AP094' /etc/apache2/conf-available/proxy-gateway.conf
sed -i 's|STALE_ADDR_AP094|127.0.0.1:9233/gateway|g' /etc/apache2/conf-available/proxy-gateway.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-gateway.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
