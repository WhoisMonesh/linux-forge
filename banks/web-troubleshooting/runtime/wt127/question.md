# Fix Nginx Broken Brace/Directive (auth)

Production incident on **`auth`**: `/etc/nginx/conf.d/fixsyn-auth.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
