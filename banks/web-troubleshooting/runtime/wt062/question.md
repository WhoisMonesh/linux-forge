# Fix Nginx 504 Gateway Timeout (downloads)

Production incident on **`downloads`**: `/etc/nginx/conf.d/fix504-downloads.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
