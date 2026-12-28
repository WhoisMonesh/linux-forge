# Fix Nginx 502 Bad Gateway Upstream (feed)

Nginx returns **502 Bad Gateway** on `feed.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-feed.conf` is wrong (`19999` instead of `8080`).
