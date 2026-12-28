# Fix Weak TLSv1.0 Protocol Outage (api)

Production incident on **`api`**: `/etc/nginx/conf.d/fixtls-api.conf` contains a misconfiguration (`TLSv1 TLSv1.1;`). Diagnose and repair it to `ssl_protocols TLSv1.2 TLSv1.3;`.
