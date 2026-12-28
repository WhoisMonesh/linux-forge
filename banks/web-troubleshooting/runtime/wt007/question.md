# Fix Nginx 502 Bad Gateway Upstream (auth)

Nginx returns **502 Bad Gateway** on `auth.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-auth.conf` is wrong (`19999` instead of `8080`).
