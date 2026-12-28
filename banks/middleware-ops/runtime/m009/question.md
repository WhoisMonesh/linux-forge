# Nginx Reverse Proxy for billing-api

Create Nginx virtual host `/etc/nginx/sites-available/billing-api.conf` reverse-proxying `billing-api.internal` to `http://127.0.0.1:8108` and enable it.
