```bash
grep -n 'STALE_ADDR_AP072' /etc/apache2/conf-available/proxy-catalog.conf
sed -i 's|STALE_ADDR_AP072|127.0.0.1:9211/catalog|g' /etc/apache2/conf-available/proxy-catalog.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-catalog.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
