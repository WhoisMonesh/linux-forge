# Fix Nginx Broken Directive Syntax (analytics)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-analytics.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
