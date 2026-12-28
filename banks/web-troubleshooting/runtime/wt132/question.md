# Fix Nginx Broken Directive Syntax (catalog)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-catalog.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
