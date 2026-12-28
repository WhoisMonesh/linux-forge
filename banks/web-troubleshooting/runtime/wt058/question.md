# Fix Nginx 504 Gateway Timeout (crm)

Production incident on **`crm`**: `/etc/nginx/conf.d/fix504-crm.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
