# Fix Nginx 502 Bad Gateway Upstream (admin)

Nginx returns **502 Bad Gateway** on `admin.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-admin.conf` is wrong (`19999` instead of `8080`).
