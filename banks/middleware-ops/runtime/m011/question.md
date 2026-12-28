# Nginx Reverse Proxy for webhook-api

Create Nginx virtual host `/etc/nginx/sites-available/webhook-api.conf` reverse-proxying `webhook-api.internal` to `http://127.0.0.1:8110` and enable it.
