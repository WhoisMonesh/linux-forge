```bash
grep -n 'STALE_ADDR_M016' /etc/nginx/sites-available/media-api.conf
sed -i 's|STALE_ADDR_M016|127.0.0.1:8115|g' /etc/nginx/sites-available/media-api.conf
ln -sfn /etc/nginx/sites-available/media-api.conf /etc/nginx/sites-enabled/media-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/media-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
