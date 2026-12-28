# Fix Nginx Broken Directive Syntax (email)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-email.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
