# Fix Nginx 504 Gateway Timeout (admin)

Production incident on **`admin`**: `/etc/nginx/conf.d/fix504-admin.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
