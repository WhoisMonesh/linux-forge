# Fix Nginx 502 Bad Gateway Upstream (blog)

Nginx returns **502 Bad Gateway** on `blog.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-blog.conf` is wrong (`19999` instead of `8080`).
