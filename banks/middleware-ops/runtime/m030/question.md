# Nginx Reverse Proxy for email-worker

Create Nginx virtual host `/etc/nginx/sites-available/email-worker.conf` reverse-proxying `email-worker.internal` to `http://127.0.0.1:8129` and enable it.
