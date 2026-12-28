# Fix Nginx 504 Gateway Timeout (chat)

Slow API calls on `chat.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-chat.conf`.
