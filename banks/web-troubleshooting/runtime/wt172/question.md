# Fix Weak TLSv1.0 Protocol Outage (catalog)

Production incident on **`catalog`**: `/etc/nginx/conf.d/fixtls-catalog.conf` contains a misconfiguration (`TLSv1 TLSv1.1;`). Diagnose and repair it to `ssl_protocols TLSv1.2 TLSv1.3;`.
