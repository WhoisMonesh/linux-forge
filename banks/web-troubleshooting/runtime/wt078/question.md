# Fix Nginx 504 Gateway Timeout (helpdesk)

Production incident on **`helpdesk`**: `/etc/nginx/conf.d/fix504-helpdesk.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
