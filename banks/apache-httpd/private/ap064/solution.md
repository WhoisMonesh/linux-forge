```bash
grep -n 'STALE_ADDR_AP064' /etc/apache2/conf-available/proxy-api.conf
sed -i 's|STALE_ADDR_AP064|127.0.0.1:9203/api|g' /etc/apache2/conf-available/proxy-api.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
