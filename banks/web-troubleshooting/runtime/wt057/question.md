# Fix Nginx 504 Gateway Timeout (config)

Production incident on **`config`**: `/etc/nginx/conf.d/fix504-config.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
