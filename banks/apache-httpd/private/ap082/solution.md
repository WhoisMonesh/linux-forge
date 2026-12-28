```bash
grep -n 'STALE_ADDR_AP082' /etc/apache2/conf-available/proxy-downloads.conf
sed -i 's|STALE_ADDR_AP082|127.0.0.1:9221/downloads|g' /etc/apache2/conf-available/proxy-downloads.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-downloads.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP082`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
