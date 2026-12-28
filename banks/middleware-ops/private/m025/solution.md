```bash
grep -n 'STALE_ADDR_M025' /etc/nginx/sites-available/graphql-gw.conf
sed -i 's|STALE_ADDR_M025|127.0.0.1:8124|g' /etc/nginx/sites-available/graphql-gw.conf
ln -sfn /etc/nginx/sites-available/graphql-gw.conf /etc/nginx/sites-enabled/graphql-gw.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/sites-available/graphql-gw.conf` contained a drifted/misconfigured value (`STALE_ADDR_M025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
