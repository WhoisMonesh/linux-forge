# Fix Nginx 502 Bad Gateway Upstream (cms)

Nginx returns **502 Bad Gateway** on `cms.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-cms.conf` is wrong (`19999` instead of `8080`).
