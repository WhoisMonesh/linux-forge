```bash
grep -n 'STALE_ADDR_AP076' /etc/apache2/conf-available/proxy-cms.conf
sed -i 's|STALE_ADDR_AP076|127.0.0.1:9215/cms|g' /etc/apache2/conf-available/proxy-cms.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-cms.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
