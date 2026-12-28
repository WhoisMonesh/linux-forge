```bash
grep -n 'STALE_ADDR_AP101' /etc/apache2/conf-available/proxy-images.conf
sed -i 's|STALE_ADDR_AP101|127.0.0.1:9240/images|g' /etc/apache2/conf-available/proxy-images.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-images.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
