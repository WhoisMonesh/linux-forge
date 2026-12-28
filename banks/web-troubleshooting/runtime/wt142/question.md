# Fix Nginx Broken Brace/Directive (downloads)

Production incident on **`downloads`**: `/etc/nginx/conf.d/fixsyn-downloads.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
