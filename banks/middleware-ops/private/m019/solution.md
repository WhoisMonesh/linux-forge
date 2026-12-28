```bash
grep -n 'STALE_ADDR_M019' /etc/nginx/sites-available/scheduler-api.conf
sed -i 's|STALE_ADDR_M019|127.0.0.1:8118|g' /etc/nginx/sites-available/scheduler-api.conf
ln -sfn /etc/nginx/sites-available/scheduler-api.conf /etc/nginx/sites-enabled/scheduler-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/scheduler-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M019`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
