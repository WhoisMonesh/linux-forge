# Fix Nginx 502 Bad Gateway Upstream (cart)

Nginx returns **502 Bad Gateway** on `cart.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-cart.conf` is wrong (`19999` instead of `8080`).
