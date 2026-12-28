```bash
grep -n 'STALE_ADDR_M029' /etc/nginx/sites-available/pdf-worker.conf
sed -i 's|STALE_ADDR_M029|127.0.0.1:8128|g' /etc/nginx/sites-available/pdf-worker.conf
ln -sfn /etc/nginx/sites-available/pdf-worker.conf /etc/nginx/sites-enabled/pdf-worker.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/pdf-worker.conf` contained a drifted/misconfigured value (`STALE_ADDR_M029`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
