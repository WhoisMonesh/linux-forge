# Fix Nginx 502 Bad Gateway Upstream (flags)

Nginx returns **502 Bad Gateway** on `flags.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-flags.conf` is wrong (`19999` instead of `8080`).
