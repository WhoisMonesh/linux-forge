# Nginx Reverse Proxy for auth-api

Create Nginx virtual host `/etc/nginx/sites-available/auth-api.conf` reverse-proxying `auth-api.internal` to `http://127.0.0.1:8103` and enable it.
