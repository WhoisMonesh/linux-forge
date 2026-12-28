```bash
grep -n 'STALE_ADDR_AP080' /etc/apache2/conf-available/proxy-data.conf
sed -i 's|STALE_ADDR_AP080|127.0.0.1:9219/data|g' /etc/apache2/conf-available/proxy-data.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-data.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP080`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
