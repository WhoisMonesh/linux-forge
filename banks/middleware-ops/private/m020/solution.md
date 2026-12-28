```bash
grep -n 'STALE_ADDR_M020' /etc/nginx/sites-available/ingestion-api.conf
sed -i 's|STALE_ADDR_M020|127.0.0.1:8119|g' /etc/nginx/sites-available/ingestion-api.conf
ln -sfn /etc/nginx/sites-available/ingestion-api.conf /etc/nginx/sites-enabled/ingestion-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/ingestion-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M020`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
