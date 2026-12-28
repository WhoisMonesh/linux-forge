# Fix Nginx 504 Gateway Timeout (gateway)

Production incident on **`gateway`**: `/etc/nginx/conf.d/fix504-gateway.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
