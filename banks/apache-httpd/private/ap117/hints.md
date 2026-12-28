Inspect `/etc/apache2/conf-available/proxy-notify.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:9256/notify` without deleting the rest of the file.
