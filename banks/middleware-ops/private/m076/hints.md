Inspect `/etc/security/limits.d/www.conf` first to locate the drifted setting. Update the line so it enforces `www-data soft nofile 65536` without deleting the rest of the file.
