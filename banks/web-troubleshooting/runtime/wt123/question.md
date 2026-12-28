# Fix Nginx Broken Brace/Directive (analytics)

Production incident on **`analytics`**: `/etc/nginx/conf.d/fixsyn-analytics.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
