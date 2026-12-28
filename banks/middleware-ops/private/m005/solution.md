```bash
grep -n 'STALE_ADDR_M005' /etc/nginx/sites-available/search-api.conf
sed -i 's|STALE_ADDR_M005|127.0.0.1:8104|g' /etc/nginx/sites-available/search-api.conf
ln -sfn /etc/nginx/sites-available/search-api.conf /etc/nginx/sites-enabled/search-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/search-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M005`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
