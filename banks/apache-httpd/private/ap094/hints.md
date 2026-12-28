Inspect `/etc/apache2/conf-available/proxy-gateway.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:9233/gateway` without deleting the rest of the file.
