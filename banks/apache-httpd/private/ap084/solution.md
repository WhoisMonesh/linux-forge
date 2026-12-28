```bash
grep -n 'STALE_ADDR_AP084' /etc/apache2/conf-available/proxy-erp.conf
sed -i 's|STALE_ADDR_AP084|127.0.0.1:9223/erp|g' /etc/apache2/conf-available/proxy-erp.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-erp.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
