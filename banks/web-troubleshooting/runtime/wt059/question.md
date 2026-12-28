# Fix Nginx 504 Gateway Timeout (dashboard)

Production incident on **`dashboard`**: `/etc/nginx/conf.d/fix504-dashboard.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
