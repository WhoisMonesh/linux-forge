# Fix Nginx 502 Bad Gateway Upstream (identity)

Nginx returns **502 Bad Gateway** on `identity.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-identity.conf` is wrong (`19999` instead of `8080`).
