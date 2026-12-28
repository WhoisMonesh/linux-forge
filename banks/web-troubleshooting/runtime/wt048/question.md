# Fix Nginx 504 Gateway Timeout (billing)

Production incident on **`billing`**: `/etc/nginx/conf.d/fix504-billing.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
