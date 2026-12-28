# Fix Nginx 504 Gateway Timeout (email)

Production incident on **`email`**: `/etc/nginx/conf.d/fix504-email.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
