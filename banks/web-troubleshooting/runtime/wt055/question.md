# Fix Nginx 504 Gateway Timeout (checkout)

Production incident on **`checkout`**: `/etc/nginx/conf.d/fix504-checkout.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
