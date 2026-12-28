# Fix Nginx 504 Gateway Timeout (cdn)

Production incident on **`cdn`**: `/etc/nginx/conf.d/fix504-cdn.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
