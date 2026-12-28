# Fix Nginx 504 Gateway Timeout (dashboard)

Slow API calls on `dashboard.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-dashboard.conf`.
