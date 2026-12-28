```bash
grep -n 'STALE_ADDR_M028' /etc/nginx/sites-available/cdn-origin.conf
sed -i 's|STALE_ADDR_M028|127.0.0.1:8127|g' /etc/nginx/sites-available/cdn-origin.conf
ln -sfn /etc/nginx/sites-available/cdn-origin.conf /etc/nginx/sites-enabled/cdn-origin.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/cdn-origin.conf` contained a drifted/misconfigured value (`STALE_ADDR_M028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
