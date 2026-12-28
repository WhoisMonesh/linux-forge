# Fix Nginx 504 Gateway Timeout (config)

Slow API calls on `config.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-config.conf`.
