# Fix Nginx 504 Gateway Timeout (helpdesk)

Slow API calls on `helpdesk.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-helpdesk.conf`.
