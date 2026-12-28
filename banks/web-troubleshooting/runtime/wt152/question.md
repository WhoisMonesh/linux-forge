# Fix Nginx Broken Brace/Directive (forum)

Production incident on **`forum`**: `/etc/nginx/conf.d/fixsyn-forum.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
