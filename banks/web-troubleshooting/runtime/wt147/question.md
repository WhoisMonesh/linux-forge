# Fix Nginx Broken Brace/Directive (feed)

Production incident on **`feed`**: `/etc/nginx/conf.d/fixsyn-feed.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
