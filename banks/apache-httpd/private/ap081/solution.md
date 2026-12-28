```bash
grep -n 'STALE_ADDR_AP081' /etc/apache2/conf-available/proxy-docs.conf
sed -i 's|STALE_ADDR_AP081|127.0.0.1:9220/docs|g' /etc/apache2/conf-available/proxy-docs.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-docs.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
