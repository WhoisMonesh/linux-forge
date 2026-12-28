# Nginx Reverse Proxy for scheduler-api

Create Nginx virtual host `/etc/nginx/sites-available/scheduler-api.conf` reverse-proxying `scheduler-api.internal` to `http://127.0.0.1:8118` and enable it.
