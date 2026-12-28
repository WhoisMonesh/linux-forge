```bash
grep -n 'STALE_ADDR_AP088' /etc/apache2/conf-available/proxy-files.conf
sed -i 's|STALE_ADDR_AP088|127.0.0.1:9227/files|g' /etc/apache2/conf-available/proxy-files.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-files.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
