```bash
grep -n 'STALE_ADDR_AP103' /etc/apache2/conf-available/proxy-inventory.conf
sed -i 's|STALE_ADDR_AP103|127.0.0.1:9242/inventory|g' /etc/apache2/conf-available/proxy-inventory.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-inventory.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
