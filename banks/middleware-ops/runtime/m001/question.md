# Nginx Reverse Proxy for payments-api

Create Nginx virtual host `/etc/nginx/sites-available/payments-api.conf` reverse-proxying `payments-api.internal` to `http://127.0.0.1:8100` and enable it.
