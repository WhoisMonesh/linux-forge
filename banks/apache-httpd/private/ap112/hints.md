Inspect `/etc/apache2/conf-available/proxy-maps.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:9251/maps` without deleting the rest of the file.
