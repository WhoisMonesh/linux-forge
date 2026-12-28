# Fix Nginx Broken Brace/Directive (cms)

Production incident on **`cms`**: `/etc/nginx/conf.d/fixsyn-cms.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
