# Fix Nginx 502 Bad Gateway Upstream (grpc)

Nginx returns **502 Bad Gateway** on `grpc.internal` — the upstream port in `/etc/nginx/sites-enabled/fix502-grpc.conf` is wrong (`19999` instead of `8080`).
