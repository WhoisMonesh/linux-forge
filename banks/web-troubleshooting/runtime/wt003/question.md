# Fix Nginx 502 Bad Gateway Upstream (analytics)

Nginx returns **502 Bad Gateway** on `analytics.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-analytics.conf` is wrong (`19999` instead of `8080`).
