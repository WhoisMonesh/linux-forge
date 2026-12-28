# Fix Nginx Broken Directive Syntax (downloads)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-downloads.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
