# Fix Nginx 502 Bad Gateway Upstream (audit)

Production incident on **`audit`**: `/etc/nginx/sites-enabled/fix502-audit.conf` contains a misconfiguration (`19999`). Diagnose and repair it to `proxy_pass http://127.0.0.1:8080;`.
