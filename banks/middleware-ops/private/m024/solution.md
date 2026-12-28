```bash
grep -n 'STALE_ADDR_M024' /etc/nginx/sites-available/sessions-api.conf
sed -i 's|STALE_ADDR_M024|127.0.0.1:8123|g' /etc/nginx/sites-available/sessions-api.conf
ln -sfn /etc/nginx/sites-available/sessions-api.conf /etc/nginx/sites-enabled/sessions-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/sessions-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
