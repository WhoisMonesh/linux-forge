# Fix Weak TLSv1.0 Protocol Outage (email)

Production incident on **`email`**: `/etc/nginx/conf.d/fixtls-email.conf` contains a misconfiguration (`TLSv1 TLSv1.1;`). Diagnose and repair it to `ssl_protocols TLSv1.2 TLSv1.3;`.
