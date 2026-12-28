# Fix Nginx Broken Brace/Directive (graphql)

Production incident on **`graphql`**: `/etc/nginx/conf.d/fixsyn-graphql.conf` contains a misconfiguration (`BROKEN_DIRECTIVE foo;`). Diagnose and repair it to `server_tokens off;`.
