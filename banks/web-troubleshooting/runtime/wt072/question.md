# Fix Nginx 504 Gateway Timeout (forum)

Production incident on **`forum`**: `/etc/nginx/conf.d/fix504-forum.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
