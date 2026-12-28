# Fix Nginx Broken Directive Syntax (finance)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-finance.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
