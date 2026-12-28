```bash
grep -n 'STALE_ADDR_AP065' /etc/apache2/conf-available/proxy-assets.conf
sed -i 's|STALE_ADDR_AP065|127.0.0.1:9204/assets|g' /etc/apache2/conf-available/proxy-assets.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-assets.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
