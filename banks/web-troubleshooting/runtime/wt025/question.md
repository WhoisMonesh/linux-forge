# Fix Nginx 502 Bad Gateway Upstream (events)

Production incident on **`events`**: `/etc/nginx/sites-enabled/fix502-events.conf` contains a misconfiguration (`19999`). Diagnose and repair it to `proxy_pass http://127.0.0.1:8080;`.
