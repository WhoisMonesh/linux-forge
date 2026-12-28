# Fix Nginx 502 Bad Gateway Upstream (assets)

Nginx returns **502 Bad Gateway** on `assets.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-assets.conf` is wrong (`19999` instead of `8080`).
