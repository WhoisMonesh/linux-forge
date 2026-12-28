# Fix Nginx Broken Brace/Directive (helpdesk)

Production incident on **`helpdesk`**: `/etc/nginx/conf.d/fixsyn-helpdesk.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
