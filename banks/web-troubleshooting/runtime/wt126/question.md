# Fix Nginx Broken Directive Syntax (audit)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-audit.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
