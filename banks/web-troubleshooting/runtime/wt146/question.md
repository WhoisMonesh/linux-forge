# Fix Nginx Broken Directive Syntax (export)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-export.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
