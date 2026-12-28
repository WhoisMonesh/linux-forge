# Nginx Reverse Proxy for pdf-worker

Create Nginx virtual host `/etc/nginx/sites-available/pdf-worker.conf` reverse-proxying `pdf-worker.internal` to `http://127.0.0.1:8128` and enable it.
