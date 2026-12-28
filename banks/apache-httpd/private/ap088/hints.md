Inspect `/etc/apache2/conf-available/proxy-files.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:9227/files` without deleting the rest of the file.
