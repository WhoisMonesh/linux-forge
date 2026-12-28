# Nginx Reverse Proxy for metrics-api

Create Nginx virtual host `/etc/nginx/sites-available/metrics-api.conf` reverse-proxying `metrics-api.internal` to `http://127.0.0.1:8120` and enable it.
