```bash
grep -n 'STALE_ADDR_AP093' /etc/apache2/conf-available/proxy-fraud.conf
sed -i 's|STALE_ADDR_AP093|127.0.0.1:9232/fraud|g' /etc/apache2/conf-available/proxy-fraud.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-fraud.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
