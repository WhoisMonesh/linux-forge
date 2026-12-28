# Fix Nginx 502 Bad Gateway Upstream (audit)

Nginx returns **502 Bad Gateway** on `audit.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-audit.conf` is wrong (`19999` instead of `8080`).
