# Fix Nginx Broken Directive Syntax (data)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-data.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
