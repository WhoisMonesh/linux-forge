```bash
grep -n 'STALE_ADDR_M002' /etc/nginx/sites-available/orders-api.conf
sed -i 's|STALE_ADDR_M002|127.0.0.1:8101|g' /etc/nginx/sites-available/orders-api.conf
ln -sfn /etc/nginx/sites-available/orders-api.conf /etc/nginx/sites-enabled/orders-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/orders-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
