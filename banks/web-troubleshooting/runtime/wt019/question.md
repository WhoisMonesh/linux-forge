# Fix Nginx 502 Bad Gateway Upstream (dashboard)

Production incident on **`dashboard`**: `/etc/nginx/sites-enabled/fix502-dashboard.conf` contains a misconfiguration (`19999`). Diagnose and repair it to `proxy_pass http://127.0.0.1:8080;`.
