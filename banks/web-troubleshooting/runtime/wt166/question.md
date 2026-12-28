# Fix Weak TLSv1.0 Protocol Outage (audit)

Production incident on **`audit`**: `/etc/nginx/conf.d/fixtls-audit.conf` contains a misconfiguration (`TLSv1 TLSv1.1;`). Diagnose and repair it to `ssl_protocols TLSv1.2 TLSv1.3;`.
