# Nginx Reverse Proxy for inventory-api

Create Nginx virtual host `/etc/nginx/sites-available/inventory-api.conf` reverse-proxying `inventory-api.internal` to `http://127.0.0.1:8102` and enable it.
