# Fix Nginx 504 Gateway Timeout (admin)

Slow API calls on `admin.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-admin.conf`.
