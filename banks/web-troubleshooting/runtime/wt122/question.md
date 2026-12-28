# Fix Nginx Broken Directive Syntax (admin)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-admin.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
