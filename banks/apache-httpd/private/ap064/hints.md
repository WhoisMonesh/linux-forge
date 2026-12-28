Inspect `/etc/apache2/conf-available/proxy-api.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:9203/api` without deleting the rest of the file.
