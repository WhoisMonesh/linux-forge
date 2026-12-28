# Fix Nginx Broken Directive Syntax (erp)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-erp.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
