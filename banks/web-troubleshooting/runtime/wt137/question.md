# Fix Nginx Broken Directive Syntax (config)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-config.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
