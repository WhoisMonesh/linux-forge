# Fix Nginx Broken Brace/Directive (erp)

Production incident on **`erp`**: `/etc/nginx/conf.d/fixsyn-erp.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
