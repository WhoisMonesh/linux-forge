```bash
grep -n 'STALE_ADDR_M006' /etc/nginx/sites-available/shipping-api.conf
sed -i 's|STALE_ADDR_M006|127.0.0.1:8105|g' /etc/nginx/sites-available/shipping-api.conf
ln -sfn /etc/nginx/sites-available/shipping-api.conf /etc/nginx/sites-enabled/shipping-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/shipping-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M006`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
