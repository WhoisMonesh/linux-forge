# Fix Nginx 502 Bad Gateway Upstream (docs)

Nginx returns **502 Bad Gateway** on `docs.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-docs.conf` is wrong (`19999` instead of `8080`).
