# Fix Nginx Broken Brace/Directive (files)

Production incident on **`files`**: `/etc/nginx/conf.d/fixsyn-files.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
