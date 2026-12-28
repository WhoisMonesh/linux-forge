# Fix Nginx Broken Brace/Directive (email)

Production incident on **`email`**: `/etc/nginx/conf.d/fixsyn-email.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
