```bash
grep -n 'STALE_ADDR_M015' /etc/nginx/sites-available/reports-api.conf
sed -i 's|STALE_ADDR_M015|127.0.0.1:8114|g' /etc/nginx/sites-available/reports-api.conf
ln -sfn /etc/nginx/sites-available/reports-api.conf /etc/nginx/sites-enabled/reports-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/reports-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
