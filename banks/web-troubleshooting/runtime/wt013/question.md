# Fix Nginx 502 Bad Gateway Upstream (cdn)

Nginx returns **502 Bad Gateway** on `cdn.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-cdn.conf` is wrong (`19999` instead of `8080`).
