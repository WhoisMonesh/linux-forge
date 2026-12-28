# Fix Nginx Broken Brace/Directive (api)

Production incident on **`api`**: `/etc/nginx/conf.d/fixsyn-api.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
