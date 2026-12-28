# Fix Nginx 502 Bad Gateway Upstream (helpdesk)

Nginx returns **502 Bad Gateway** on `helpdesk.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-helpdesk.conf` is wrong (`19999` instead of `8080`).
