# Fix Nginx Broken Brace/Directive (chat)

Production incident on **`chat`**: `/etc/nginx/conf.d/fixsyn-chat.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
