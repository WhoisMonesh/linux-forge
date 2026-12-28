# Fix Nginx 502 Bad Gateway Upstream (forum)

Nginx returns **502 Bad Gateway** on `forum.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-forum.conf` is wrong (`19999` instead of `8080`).
