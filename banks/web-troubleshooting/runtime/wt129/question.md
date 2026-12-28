# Fix Nginx Broken Brace/Directive (blog)

Production incident on **`blog`**: `/etc/nginx/conf.d/fixsyn-blog.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
