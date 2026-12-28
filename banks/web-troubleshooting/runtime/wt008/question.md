# Fix Nginx 502 Bad Gateway Upstream (billing)

Nginx returns **502 Bad Gateway** on `billing.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-billing.conf` is wrong (`19999` instead of `8080`).
