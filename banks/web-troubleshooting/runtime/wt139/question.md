# Fix Nginx Broken Directive Syntax (dashboard)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-dashboard.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
