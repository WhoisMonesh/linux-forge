```bash
grep -n 'STALE_ADDR_M003' /etc/nginx/sites-available/inventory-api.conf
sed -i 's|STALE_ADDR_M003|127.0.0.1:8102|g' /etc/nginx/sites-available/inventory-api.conf
ln -sfn /etc/nginx/sites-available/inventory-api.conf /etc/nginx/sites-enabled/inventory-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/inventory-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
