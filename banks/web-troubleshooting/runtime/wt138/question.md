# Fix Nginx Broken Brace/Directive (crm)

Production incident on **`crm`**: `/etc/nginx/conf.d/fixsyn-crm.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
