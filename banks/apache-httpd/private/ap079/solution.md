```bash
grep -n 'STALE_ADDR_AP079' /etc/apache2/conf-available/proxy-dashboard.conf
sed -i 's|STALE_ADDR_AP079|127.0.0.1:9218/dashboard|g' /etc/apache2/conf-available/proxy-dashboard.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-dashboard.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP079`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
