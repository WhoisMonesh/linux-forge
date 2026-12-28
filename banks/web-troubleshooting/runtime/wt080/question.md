# Fix Nginx 504 Gateway Timeout (identity)

Slow API calls on `identity.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-identity.conf`.
