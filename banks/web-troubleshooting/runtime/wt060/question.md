# Fix Nginx 504 Gateway Timeout (data)

Production incident on **`data`**: `/etc/nginx/conf.d/fix504-data.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
