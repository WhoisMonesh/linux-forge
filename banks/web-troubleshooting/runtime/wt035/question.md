# Fix Nginx 502 Bad Gateway Upstream (geo)

Nginx returns **502 Bad Gateway** on `geo.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-geo.conf` is wrong (`19999` instead of `8080`).
