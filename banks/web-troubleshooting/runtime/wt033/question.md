# Fix Nginx 502 Bad Gateway Upstream (fraud)

Nginx returns **502 Bad Gateway** on `fraud.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-fraud.conf` is wrong (`19999` instead of `8080`).
