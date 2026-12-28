# Fix Nginx Broken Brace/Directive (data)

Production incident on **`data`**: `/etc/nginx/conf.d/fixsyn-data.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
