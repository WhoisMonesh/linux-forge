# Fix Nginx 504 Gateway Timeout (erp)

Production incident on **`erp`**: `/etc/nginx/conf.d/fix504-erp.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
