# Fix Nginx Broken Directive Syntax (geo)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-geo.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
