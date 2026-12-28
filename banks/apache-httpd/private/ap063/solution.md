```bash
grep -n 'STALE_ADDR_AP063' /etc/apache2/conf-available/proxy-analytics.conf
sed -i 's|STALE_ADDR_AP063|127.0.0.1:9202/analytics|g' /etc/apache2/conf-available/proxy-analytics.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-analytics.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
