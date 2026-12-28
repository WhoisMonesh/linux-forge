# Fix Nginx Broken Directive Syntax (fraud)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-fraud.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
