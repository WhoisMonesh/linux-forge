# Fix Nginx 502 Bad Gateway Upstream (gateway)

Nginx returns **502 Bad Gateway** on `gateway.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-gateway.conf` is wrong (`19999` instead of `8080`).
