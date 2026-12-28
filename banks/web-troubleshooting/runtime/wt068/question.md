# Fix Nginx 504 Gateway Timeout (files)

Production incident on **`files`**: `/etc/nginx/conf.d/fix504-files.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
