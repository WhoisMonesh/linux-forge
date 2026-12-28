```bash
grep -n 'STALE_ADDR_AP062' /etc/apache2/conf-available/proxy-admin.conf
sed -i 's|STALE_ADDR_AP062|127.0.0.1:9201/admin|g' /etc/apache2/conf-available/proxy-admin.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-admin.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
