```bash
grep -n 'STALE_ADDR_M013' /etc/nginx/sites-available/pricing-api.conf
sed -i 's|STALE_ADDR_M013|127.0.0.1:8112|g' /etc/nginx/sites-available/pricing-api.conf
ln -sfn /etc/nginx/sites-available/pricing-api.conf /etc/nginx/sites-enabled/pricing-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/pricing-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M013`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
