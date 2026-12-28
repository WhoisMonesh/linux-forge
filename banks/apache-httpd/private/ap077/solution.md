```bash
grep -n 'STALE_ADDR_AP077' /etc/apache2/conf-available/proxy-config.conf
sed -i 's|STALE_ADDR_AP077|127.0.0.1:9216/config|g' /etc/apache2/conf-available/proxy-config.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-config.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
