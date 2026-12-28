```bash
grep -n 'STALE_ADDR_M011' /etc/nginx/sites-available/webhook-api.conf
sed -i 's|STALE_ADDR_M011|127.0.0.1:8110|g' /etc/nginx/sites-available/webhook-api.conf
ln -sfn /etc/nginx/sites-available/webhook-api.conf /etc/nginx/sites-enabled/webhook-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/webhook-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M011`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
