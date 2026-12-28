```bash
grep -n 'STALE_ADDR_AP099' /etc/apache2/conf-available/proxy-hr.conf
sed -i 's|STALE_ADDR_AP099|127.0.0.1:9238/hr|g' /etc/apache2/conf-available/proxy-hr.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-hr.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
