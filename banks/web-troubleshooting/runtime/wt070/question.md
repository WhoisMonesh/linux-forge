# Fix Nginx 504 Gateway Timeout (flags)

Production incident on **`flags`**: `/etc/nginx/conf.d/fix504-flags.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
