Inspect `/etc/apache2/conf-available/proxy-catalog.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:9211/catalog` without deleting the rest of the file.
