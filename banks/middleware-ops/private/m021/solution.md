```bash
grep -n 'STALE_ADDR_M021' /etc/nginx/sites-available/metrics-api.conf
sed -i 's|STALE_ADDR_M021|127.0.0.1:8120|g' /etc/nginx/sites-available/metrics-api.conf
ln -sfn /etc/nginx/sites-available/metrics-api.conf /etc/nginx/sites-enabled/metrics-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/metrics-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M021`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
