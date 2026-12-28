# Fix Nginx 502 Bad Gateway Upstream (cdn)

Production incident on **`cdn`**: `/etc/nginx/sites-enabled/fix502-cdn.conf` contains a misconfiguration (`19999`). Diagnose and repair it to `proxy_pass http://127.0.0.1:8080;`.
