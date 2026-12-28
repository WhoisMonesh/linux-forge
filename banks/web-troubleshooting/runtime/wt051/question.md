# Fix Nginx 504 Gateway Timeout (cart)

Slow API calls on `cart.internal` trigger **504 Gateway Timeout**. Raise `proxy_read_timeout` from `1s` to **`60s`** in `/etc/nginx/conf.d/fix504-cart.conf`.
