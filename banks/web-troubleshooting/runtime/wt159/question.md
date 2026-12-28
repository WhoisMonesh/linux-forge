# Fix Nginx Broken Directive Syntax (hr)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-hr.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
