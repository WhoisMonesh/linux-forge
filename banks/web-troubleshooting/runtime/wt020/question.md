# Fix Nginx 502 Bad Gateway Upstream (data)

Nginx returns **502 Bad Gateway** on `data.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-data.conf` is wrong (`19999` instead of `8080`).
