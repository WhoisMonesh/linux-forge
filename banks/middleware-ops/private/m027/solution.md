```bash
grep -n 'STALE_ADDR_M027' /etc/nginx/sites-available/oauth-proxy.conf
sed -i 's|STALE_ADDR_M027|127.0.0.1:8126|g' /etc/nginx/sites-available/oauth-proxy.conf
ln -sfn /etc/nginx/sites-available/oauth-proxy.conf /etc/nginx/sites-enabled/oauth-proxy.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/oauth-proxy.conf` contained a drifted/misconfigured value (`STALE_ADDR_M027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
