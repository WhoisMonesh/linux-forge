```bash
grep -n 'STALE_ADDR_AP086' /etc/apache2/conf-available/proxy-export.conf
sed -i 's|STALE_ADDR_AP086|127.0.0.1:9225/export|g' /etc/apache2/conf-available/proxy-export.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-export.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
