# Fix Nginx 502 Bad Gateway Upstream (erp)

Nginx returns **502 Bad Gateway** on `erp.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-erp.conf` is wrong (`19999` instead of `8080`).
