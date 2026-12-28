# Nginx Reverse Proxy for audit-api

Create Nginx virtual host `/etc/nginx/sites-available/audit-api.conf` reverse-proxying `audit-api.internal` to `http://127.0.0.1:8117` and enable it.
