```bash
grep -n 'STALE_ADDR_M010' /etc/nginx/sites-available/analytics-api.conf
sed -i 's|STALE_ADDR_M010|127.0.0.1:8109|g' /etc/nginx/sites-available/analytics-api.conf
ln -sfn /etc/nginx/sites-available/analytics-api.conf /etc/nginx/sites-enabled/analytics-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/analytics-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
