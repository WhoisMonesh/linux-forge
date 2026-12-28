# Fix Nginx Broken Brace/Directive (fraud)

Production incident on **`fraud`**: `/etc/nginx/conf.d/fixsyn-fraud.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
