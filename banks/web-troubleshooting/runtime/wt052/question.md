# Fix Nginx 504 Gateway Timeout (catalog)

Production incident on **`catalog`**: `/etc/nginx/conf.d/fix504-catalog.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
