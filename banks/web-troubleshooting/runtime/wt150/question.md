# Fix Nginx Broken Brace/Directive (flags)

Production incident on **`flags`**: `/etc/nginx/conf.d/fixsyn-flags.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
