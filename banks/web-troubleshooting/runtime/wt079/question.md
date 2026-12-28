# Fix Nginx 504 Gateway Timeout (hr)

Production incident on **`hr`**: `/etc/nginx/conf.d/fix504-hr.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
