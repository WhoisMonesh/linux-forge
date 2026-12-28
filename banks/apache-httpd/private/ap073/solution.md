```bash
grep -n 'STALE_ADDR_AP073' /etc/apache2/conf-available/proxy-cdn.conf
sed -i 's|STALE_ADDR_AP073|127.0.0.1:9212/cdn|g' /etc/apache2/conf-available/proxy-cdn.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-cdn.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
