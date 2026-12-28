# Fix Nginx 504 Gateway Timeout (analytics)

Production incident on **`analytics`**: `/etc/nginx/conf.d/fix504-analytics.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
