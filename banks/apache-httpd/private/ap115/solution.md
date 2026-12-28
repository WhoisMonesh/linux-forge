```bash
grep -n 'STALE_ADDR_AP115' /etc/apache2/conf-available/proxy-metrics.conf
sed -i 's|STALE_ADDR_AP115|127.0.0.1:9254/metrics|g' /etc/apache2/conf-available/proxy-metrics.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-metrics.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
