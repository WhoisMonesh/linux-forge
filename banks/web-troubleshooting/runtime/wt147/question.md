# Fix Nginx Broken Directive Syntax (feed)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-feed.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
