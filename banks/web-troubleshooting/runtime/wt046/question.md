# Fix Nginx 504 Gateway Timeout (audit)

Production incident on **`audit`**: `/etc/nginx/conf.d/fix504-audit.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
