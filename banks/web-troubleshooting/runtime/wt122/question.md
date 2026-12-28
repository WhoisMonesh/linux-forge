# Fix Nginx Broken Brace/Directive (admin)

Production incident on **`admin`**: `/etc/nginx/conf.d/fixsyn-admin.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
