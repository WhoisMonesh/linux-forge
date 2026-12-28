# Fix Nginx Broken Brace/Directive (checkout)

Production incident on **`checkout`**: `/etc/nginx/conf.d/fixsyn-checkout.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
