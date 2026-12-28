# Fix Nginx Broken Directive Syntax (events)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-events.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
