# Fix Nginx Broken Brace/Directive (catalog)

Production incident on **`catalog`**: `/etc/nginx/conf.d/fixsyn-catalog.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
