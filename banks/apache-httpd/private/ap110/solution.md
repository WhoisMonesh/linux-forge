```bash
grep -n 'STALE_ADDR_AP110' /etc/apache2/conf-available/proxy-loyalty.conf
sed -i 's|STALE_ADDR_AP110|127.0.0.1:9249/loyalty|g' /etc/apache2/conf-available/proxy-loyalty.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-loyalty.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
