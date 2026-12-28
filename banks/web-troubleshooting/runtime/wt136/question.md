# Fix Nginx Broken Directive Syntax (cms)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-cms.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
