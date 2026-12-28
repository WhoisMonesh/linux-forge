# Fix Nginx 504 Gateway Timeout (cms)

Production incident on **`cms`**: `/etc/nginx/conf.d/fix504-cms.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
