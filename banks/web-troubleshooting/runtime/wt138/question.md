# Fix Nginx Broken Directive Syntax (crm)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-crm.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
