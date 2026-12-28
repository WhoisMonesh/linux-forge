# Fix Nginx 502 Bad Gateway Upstream (hr)

Nginx returns **502 Bad Gateway** on `hr.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-hr.conf` is wrong (`19999` instead of `8080`).
