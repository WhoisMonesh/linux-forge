Inspect `/etc/apache2/conf-available/proxy-metrics.conf` first to locate the drifted setting. Update the line so it enforces `127.0.0.1:9254/metrics` without deleting the rest of the file.
