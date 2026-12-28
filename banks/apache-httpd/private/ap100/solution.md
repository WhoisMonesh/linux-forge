```bash
grep -n 'STALE_ADDR_AP100' /etc/apache2/conf-available/proxy-identity.conf
sed -i 's|STALE_ADDR_AP100|127.0.0.1:9239/identity|g' /etc/apache2/conf-available/proxy-identity.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-identity.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
