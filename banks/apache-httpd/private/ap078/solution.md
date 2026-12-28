```bash
grep -n 'STALE_ADDR_AP078' /etc/apache2/conf-available/proxy-crm.conf
sed -i 's|STALE_ADDR_AP078|127.0.0.1:9217/crm|g' /etc/apache2/conf-available/proxy-crm.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-crm.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
