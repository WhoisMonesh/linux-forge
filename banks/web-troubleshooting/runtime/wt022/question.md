# Fix Nginx 502 Bad Gateway Upstream (downloads)

Nginx returns **502 Bad Gateway** on `downloads.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-downloads.conf` is wrong (`19999` instead of `8080`).
