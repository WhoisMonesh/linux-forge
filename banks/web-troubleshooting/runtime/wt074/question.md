# Fix Nginx 504 Gateway Timeout (gateway)

Slow API calls on `gateway.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-gateway.conf`.
