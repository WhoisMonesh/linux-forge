# Fix Nginx Broken Brace/Directive (export)

Production incident on **`export`**: `/etc/nginx/conf.d/fixsyn-export.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
