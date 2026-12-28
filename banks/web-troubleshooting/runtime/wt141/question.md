# Fix Nginx Broken Brace/Directive (docs)

Production incident on **`docs`**: `/etc/nginx/conf.d/fixsyn-docs.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
