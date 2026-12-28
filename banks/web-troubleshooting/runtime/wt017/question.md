# Fix Nginx 502 Bad Gateway Upstream (config)

Nginx returns **502 Bad Gateway** on `config.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-config.conf` is wrong (`19999` instead of `8080`).
