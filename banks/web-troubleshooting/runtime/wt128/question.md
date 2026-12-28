# Fix Nginx Broken Directive Syntax (billing)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-billing.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
