# Fix Nginx Broken Brace/Directive (billing)

Production incident on **`billing`**: `/etc/nginx/conf.d/fixsyn-billing.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
