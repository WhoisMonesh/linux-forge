# Nginx Reverse Proxy for ingestion-api

Create Nginx virtual host `/etc/nginx/sites-available/ingestion-api.conf` reverse-proxying `ingestion-api.internal` to `http://127.0.0.1:8119` and enable it.
