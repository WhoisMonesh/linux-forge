# Fix Nginx Broken Directive Syntax (helpdesk)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-helpdesk.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
