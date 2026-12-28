# Fix Nginx 504 Gateway Timeout (export)

Production incident on **`export`**: `/etc/nginx/conf.d/fix504-export.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
