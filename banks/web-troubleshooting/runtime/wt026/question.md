# Fix Nginx 502 Bad Gateway Upstream (export)

Nginx returns **502 Bad Gateway** on `export.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-export.conf` is wrong (`19999` instead of `8080`).
