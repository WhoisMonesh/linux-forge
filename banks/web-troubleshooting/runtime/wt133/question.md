# Fix Nginx Broken Directive Syntax (cdn)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-cdn.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
