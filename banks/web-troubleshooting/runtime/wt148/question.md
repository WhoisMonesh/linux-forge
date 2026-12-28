# Fix Nginx Broken Directive Syntax (files)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-files.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
