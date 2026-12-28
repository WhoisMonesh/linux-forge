# Fix Nginx Broken Brace/Directive (forms)

Production incident on **`forms`**: `/etc/nginx/conf.d/fixsyn-forms.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
