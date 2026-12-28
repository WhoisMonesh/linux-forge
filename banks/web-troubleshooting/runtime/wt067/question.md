# Fix Nginx 504 Gateway Timeout (feed)

Production incident on **`feed`**: `/etc/nginx/conf.d/fix504-feed.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
