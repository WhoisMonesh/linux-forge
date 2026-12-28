# Fix Nginx 504 Gateway Timeout (graphql)

Production incident on **`graphql`**: `/etc/nginx/conf.d/fix504-graphql.conf` contains a misconfiguration (`proxy_read_timeout 1s;`). Diagnose and repair it to `proxy_read_timeout 60s;`.
