# Fix Nginx 502 Bad Gateway Upstream (booking)

Nginx returns **502 Bad Gateway** on `booking.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-booking.conf` is wrong (`19999` instead of `8080`).
