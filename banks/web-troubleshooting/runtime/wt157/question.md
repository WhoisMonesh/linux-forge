# Fix Nginx Broken Directive Syntax (grpc)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-grpc.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
