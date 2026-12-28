```bash
grep -n 'STALE_ADDR_AP109' /etc/apache2/conf-available/proxy-links.conf
sed -i 's|STALE_ADDR_AP109|127.0.0.1:9248/links|g' /etc/apache2/conf-available/proxy-links.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-links.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
