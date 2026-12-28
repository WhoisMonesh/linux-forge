# Fix Nginx Broken Brace/Directive (events)

Production incident on **`events`**: `/etc/nginx/conf.d/fixsyn-events.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
