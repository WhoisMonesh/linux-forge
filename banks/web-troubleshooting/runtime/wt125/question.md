# Fix Nginx Broken Directive Syntax (assets)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-assets.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
