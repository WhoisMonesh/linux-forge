# Fix Nginx Broken Directive Syntax (forms)

`nginx -t` fails on `/etc/nginx/conf.d/fixsyn-forms.conf` due to unknown directive **`BROKEN_DIRECTIVE foo;`**. Replace it with **`server_tokens off;`**.
