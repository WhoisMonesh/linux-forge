# Fix Nginx 502 Bad Gateway Upstream (files)

Nginx returns **502 Bad Gateway** on `files.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-files.conf` is wrong (`19999` instead of `8080`).
