# Fix Weak TLSv1.0 Protocol Outage (config)

Production incident on **`config`**: `/etc/nginx/conf.d/fixtls-config.conf` contains a misconfiguration (`TLSv1 TLSv1.1;`). Diagnose and repair it to `ssl_protocols TLSv1.2 TLSv1.3;`.
