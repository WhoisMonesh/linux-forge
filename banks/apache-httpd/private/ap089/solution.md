```bash
grep -n 'STALE_ADDR_AP089' /etc/apache2/conf-available/proxy-finance.conf
sed -i 's|STALE_ADDR_AP089|127.0.0.1:9228/finance|g' /etc/apache2/conf-available/proxy-finance.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-finance.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
