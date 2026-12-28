# Fix Nginx 502 Bad Gateway Upstream (crm)

Nginx returns **502 Bad Gateway** on `crm.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-crm.conf` is wrong (`19999` instead of `8080`).
