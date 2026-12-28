# Fix Nginx 502 Bad Gateway Upstream (chat)

Nginx returns **502 Bad Gateway** on `chat.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-chat.conf` is wrong (`19999` instead of `8080`).
