# Fix Weak TLSv1.0 Protocol Outage (graphql)

Production incident on **`graphql`**: `/etc/nginx/conf.d/fixtls-graphql.conf` contains a misconfiguration (`TLSv1 TLSv1.1;`). Diagnose and repair it to `ssl_protocols TLSv1.2 TLSv1.3;`.
