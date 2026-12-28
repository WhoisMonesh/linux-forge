# Fix Nginx 502 Bad Gateway Upstream (email)

Production incident on **`email`**: `/etc/nginx/sites-enabled/fix502-email.conf` contains a misconfiguration (`19999`). Diagnose and repair it to `proxy_pass http://127.0.0.1:8080;`.
