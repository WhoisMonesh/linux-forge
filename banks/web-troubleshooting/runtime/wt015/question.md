# Fix Nginx 502 Bad Gateway Upstream (checkout)

Nginx returns **502 Bad Gateway** on `checkout.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-checkout.conf` is wrong (`19999` instead of `8080`).
