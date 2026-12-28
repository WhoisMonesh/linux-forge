# Fix Nginx Broken Directive Syntax (auth)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-auth.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
