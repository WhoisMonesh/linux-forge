# Fix Nginx 504 Gateway Timeout (assets)

Production incident on **`assets`**: `/etc/nginx/conf.d/fix504-assets.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
