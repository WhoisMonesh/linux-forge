```bash
grep -n 'STALE_ADDR_M001' /etc/nginx/sites-available/payments-api.conf
sed -i 's|STALE_ADDR_M001|127.0.0.1:8100|g' /etc/nginx/sites-available/payments-api.conf
ln -sfn /etc/nginx/sites-available/payments-api.conf /etc/nginx/sites-enabled/payments-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/payments-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
