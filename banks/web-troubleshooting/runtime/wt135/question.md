# Fix Nginx Broken Directive Syntax (checkout)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-checkout.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
