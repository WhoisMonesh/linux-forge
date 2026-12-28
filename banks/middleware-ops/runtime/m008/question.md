# Nginx Reverse Proxy for notifications-api

Create Nginx virtual host `/etc/nginx/sites-available/notifications-api.conf` reverse-proxying `notifications-api.internal` to `http://127.0.0.1:8107` and enable it.
