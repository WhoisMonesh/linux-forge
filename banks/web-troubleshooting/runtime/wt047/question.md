# Fix Nginx 504 Gateway Timeout (auth)

Production incident on **`auth`**: `/etc/nginx/conf.d/fix504-auth.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
