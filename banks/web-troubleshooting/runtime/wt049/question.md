# Fix Nginx 504 Gateway Timeout (blog)

Slow API calls on `blog.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-blog.conf`.
