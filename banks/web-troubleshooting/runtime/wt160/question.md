# Fix Nginx Broken Directive Syntax (identity)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-identity.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
