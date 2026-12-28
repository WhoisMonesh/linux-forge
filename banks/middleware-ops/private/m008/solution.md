```bash
grep -n 'STALE_ADDR_M008' /etc/nginx/sites-available/notifications-api.conf
sed -i 's|STALE_ADDR_M008|127.0.0.1:8107|g' /etc/nginx/sites-available/notifications-api.conf
ln -sfn /etc/nginx/sites-available/notifications-api.conf /etc/nginx/sites-enabled/notifications-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/notifications-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
