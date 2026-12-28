```bash
grep -n 'STALE_ADDR_M007' /etc/nginx/sites-available/catalog-api.conf
sed -i 's|STALE_ADDR_M007|127.0.0.1:8106|g' /etc/nginx/sites-available/catalog-api.conf
ln -sfn /etc/nginx/sites-available/catalog-api.conf /etc/nginx/sites-enabled/catalog-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/catalog-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
