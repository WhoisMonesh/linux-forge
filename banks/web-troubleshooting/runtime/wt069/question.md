# Fix Nginx 504 Gateway Timeout (finance)

Production incident on **`finance`**: `/etc/nginx/conf.d/fix504-finance.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
