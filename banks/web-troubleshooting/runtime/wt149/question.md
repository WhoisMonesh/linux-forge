# Fix Nginx Broken Brace/Directive (finance)

Production incident on **`finance`**: `/etc/nginx/conf.d/fixsyn-finance.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
