# Fix Nginx Broken Brace/Directive (assets)

Production incident on **`assets`**: `/etc/nginx/conf.d/fixsyn-assets.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
