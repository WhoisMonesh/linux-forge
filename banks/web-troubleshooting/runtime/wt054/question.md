# Fix Nginx 504 Gateway Timeout (chat)

Production incident on **`chat`**: `/etc/nginx/conf.d/fix504-chat.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
