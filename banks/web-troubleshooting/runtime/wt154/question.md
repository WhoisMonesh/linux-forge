# Fix Nginx Broken Brace/Directive (gateway)

Production incident on **`gateway`**: `/etc/nginx/conf.d/fixsyn-gateway.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
