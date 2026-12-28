# Fix Nginx 504 Gateway Timeout (analytics)

Slow API calls on `analytics.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-analytics.conf`.
