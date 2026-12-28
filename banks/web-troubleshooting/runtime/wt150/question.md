# Fix Nginx Broken Directive Syntax (flags)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-flags.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
