# Fix Nginx Broken Brace/Directive (dashboard)

Production incident on **`dashboard`**: `/etc/nginx/conf.d/fixsyn-dashboard.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
