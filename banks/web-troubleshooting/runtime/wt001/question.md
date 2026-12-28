# Fix Nginx 502 Bad Gateway Upstream (accounts)

Nginx returns **502 Bad Gateway** on `accounts.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-accounts.conf` is wrong (`19999` instead of `8080`).
