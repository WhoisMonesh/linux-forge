# Fix Nginx 504 Gateway Timeout (docs)

Production incident on **`docs`**: `/etc/nginx/conf.d/fix504-docs.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
