```bash
grep -n 'STALE_ADDR_M017' /etc/nginx/sites-available/chat-api.conf
sed -i 's|STALE_ADDR_M017|127.0.0.1:8116|g' /etc/nginx/sites-available/chat-api.conf
ln -sfn /etc/nginx/sites-available/chat-api.conf /etc/nginx/sites-enabled/chat-api.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/chat-api.conf` contained a drifted/misconfigured value (`STALE_ADDR_M017`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
