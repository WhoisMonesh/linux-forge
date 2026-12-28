```bash
grep -n 'STALE_ADDR_AP104' /etc/apache2/conf-available/proxy-invoice.conf
sed -i 's|STALE_ADDR_AP104|127.0.0.1:9243/invoice|g' /etc/apache2/conf-available/proxy-invoice.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-invoice.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
