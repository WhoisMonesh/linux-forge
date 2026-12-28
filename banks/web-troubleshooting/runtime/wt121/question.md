# Fix Nginx Broken Brace/Directive (accounts)

Production incident on **`accounts`**: `/etc/nginx/conf.d/fixsyn-accounts.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
