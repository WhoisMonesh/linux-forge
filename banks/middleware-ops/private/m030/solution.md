```bash
grep -n 'STALE_ADDR_M030' /etc/nginx/sites-available/email-worker.conf
sed -i 's|STALE_ADDR_M030|127.0.0.1:8129|g' /etc/nginx/sites-available/email-worker.conf
ln -sfn /etc/nginx/sites-available/email-worker.conf /etc/nginx/sites-enabled/email-worker.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/email-worker.conf` contained a drifted/misconfigured value (`STALE_ADDR_M030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
