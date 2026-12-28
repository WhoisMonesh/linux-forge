# Fix Nginx 502 Bad Gateway Upstream (graphql)

Nginx returns **502 Bad Gateway** on `graphql.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-graphql.conf` is wrong (`19999` instead of `8080`).
