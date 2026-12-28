```bash
grep -n 'STALE_ADDR_M018' /etc/nginx/sites-available/audit-api.conf
sed -i 's|STALE_ADDR_M018|127.0.0.1:8117|g' /etc/nginx/sites-available/audit-api.conf
ln -sfn /etc/nginx/sites-available/audit-api.conf /etc/nginx/sites-enabled/audit-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/audit-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M018`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
