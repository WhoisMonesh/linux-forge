# Fix Nginx 502 Bad Gateway Upstream (email)

Nginx returns **502 Bad Gateway** on `email.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-email.conf` is wrong (`19999` instead of `8080`).
