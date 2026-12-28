# Fix Nginx Broken Directive Syntax (graphql)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-graphql.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
