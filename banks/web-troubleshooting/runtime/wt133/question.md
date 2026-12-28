# Fix Nginx Broken Brace/Directive (cdn)

Production incident on **`cdn`**: `/etc/nginx/conf.d/fixsyn-cdn.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
