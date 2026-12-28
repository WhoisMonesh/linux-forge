# Fix Nginx Broken Brace/Directive (geo)

Production incident on **`geo`**: `/etc/nginx/conf.d/fixsyn-geo.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
