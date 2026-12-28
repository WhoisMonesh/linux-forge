# Fix Nginx 502 Bad Gateway Upstream (fraud)

Production incident on **`fraud`**: `/etc/nginx/sites-enabled/fix502-fraud.conf` contains a misconfiguration (`19999`). Diagnose and repair it to `proxy_pass http://127.0.0.1:8080;`.
