```bash
grep -n 'STALE_ADDR_M004' /etc/nginx/sites-available/auth-api.conf
sed -i 's|STALE_ADDR_M004|127.0.0.1:8103|g' /etc/nginx/sites-available/auth-api.conf
ln -sfn /etc/nginx/sites-available/auth-api.conf /etc/nginx/sites-enabled/auth-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/auth-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
