# Fix Nginx 504 Gateway Timeout (docs)

Slow API calls on `docs.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-docs.conf`.
