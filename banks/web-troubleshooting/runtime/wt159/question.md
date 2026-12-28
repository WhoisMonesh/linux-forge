# Fix Nginx Broken Brace/Directive (hr)

Production incident on **`hr`**: `/etc/nginx/conf.d/fixsyn-hr.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
