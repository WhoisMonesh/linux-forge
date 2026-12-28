# Fix Nginx Broken Brace/Directive (config)

Production incident on **`config`**: `/etc/nginx/conf.d/fixsyn-config.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
