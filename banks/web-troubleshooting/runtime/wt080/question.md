# Fix Nginx 504 Gateway Timeout (identity)

Production incident on **`identity`**: `/etc/nginx/conf.d/fix504-identity.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
