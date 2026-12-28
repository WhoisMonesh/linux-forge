```bash
grep -n 'STALE_ADDR_AP116' /etc/apache2/conf-available/proxy-mobile.conf
sed -i 's|STALE_ADDR_AP116|127.0.0.1:9255/mobile|g' /etc/apache2/conf-available/proxy-mobile.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-mobile.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
