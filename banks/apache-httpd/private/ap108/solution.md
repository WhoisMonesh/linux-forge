```bash
grep -n 'STALE_ADDR_AP108' /etc/apache2/conf-available/proxy-legal.conf
sed -i 's|STALE_ADDR_AP108|127.0.0.1:9247/legal|g' /etc/apache2/conf-available/proxy-legal.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-legal.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
