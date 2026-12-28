# Fix Nginx Broken Directive Syntax (forum)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-forum.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
