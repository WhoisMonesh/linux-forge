# Fix Nginx Broken Brace/Directive (identity)

Production incident on **`identity`**: `/etc/nginx/conf.d/fixsyn-identity.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
