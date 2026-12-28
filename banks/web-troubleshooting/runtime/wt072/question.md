# Fix Nginx 504 Gateway Timeout (forum)

Slow API calls on `forum.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-forum.conf`.
