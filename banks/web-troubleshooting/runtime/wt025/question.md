# Fix Nginx 502 Bad Gateway Upstream (events)

Nginx returns **502 Bad Gateway** on `events.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-events.conf` is wrong (`19999` instead of `8080`).
