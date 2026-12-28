```bash
grep -n 'STALE_ADDR_AP112' /etc/apache2/conf-available/proxy-maps.conf
sed -i 's|STALE_ADDR_AP112|127.0.0.1:9251/maps|g' /etc/apache2/conf-available/proxy-maps.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-maps.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP112`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
