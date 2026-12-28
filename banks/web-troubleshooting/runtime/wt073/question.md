# Fix Nginx 504 Gateway Timeout (fraud)

Production incident on **`fraud`**: `/etc/nginx/conf.d/fix504-fraud.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
