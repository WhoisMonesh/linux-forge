Inspect `/etc/nginx/conf.d/nosniff.conf` first to locate the drifted setting. Update the line so it enforces `X-Content-Type-Options nosniff` without deleting the rest of the file.
