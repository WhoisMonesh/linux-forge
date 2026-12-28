```bash
grep -n 'STALE_ADDR_M022' /etc/nginx/sites-available/flags-api.conf
sed -i 's|STALE_ADDR_M022|127.0.0.1:8121|g' /etc/nginx/sites-available/flags-api.conf
ln -sfn /etc/nginx/sites-available/flags-api.conf /etc/nginx/sites-enabled/flags-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/flags-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M022`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
