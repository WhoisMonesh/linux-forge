# Fix Nginx 504 Gateway Timeout (events)

Production incident on **`events`**: `/etc/nginx/conf.d/fix504-events.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
