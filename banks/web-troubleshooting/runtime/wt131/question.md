# Fix Nginx Broken Brace/Directive (cart)

Production incident on **`cart`**: `/etc/nginx/conf.d/fixsyn-cart.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
