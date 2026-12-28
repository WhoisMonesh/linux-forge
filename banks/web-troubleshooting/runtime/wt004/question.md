# Fix Nginx 502 Bad Gateway Upstream (api)

Nginx returns **502 Bad Gateway** on `api.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-api.conf` is wrong (`19999` instead of `8080`).
