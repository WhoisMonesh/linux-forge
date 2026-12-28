# Fix Nginx 502 Bad Gateway Upstream (dashboard)

Nginx returns **502 Bad Gateway** on `dashboard.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-dashboard.conf` is wrong (`19999` instead of `8080`).
