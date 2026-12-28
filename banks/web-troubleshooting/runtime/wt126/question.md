# Fix Nginx Broken Brace/Directive (audit)

Production incident on **`audit`**: `/etc/nginx/conf.d/fixsyn-audit.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
