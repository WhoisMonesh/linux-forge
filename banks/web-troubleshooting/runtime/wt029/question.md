# Fix Nginx 502 Bad Gateway Upstream (finance)

Nginx returns **502 Bad Gateway** on `finance.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-finance.conf` is wrong (`19999` instead of `8080`).
