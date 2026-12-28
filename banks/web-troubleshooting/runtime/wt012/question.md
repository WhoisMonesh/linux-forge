# Fix Nginx 502 Bad Gateway Upstream (catalog)

Nginx returns **502 Bad Gateway** on `catalog.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-catalog.conf` is wrong (`19999` instead of `8080`).
