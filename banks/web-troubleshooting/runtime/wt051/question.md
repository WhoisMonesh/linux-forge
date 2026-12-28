# Fix Nginx 504 Gateway Timeout (cart)

Production incident on **`cart`**: `/etc/nginx/conf.d/fix504-cart.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
