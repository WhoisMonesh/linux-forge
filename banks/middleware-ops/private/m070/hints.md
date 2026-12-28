Inspect `/etc/nginx/conf.d/realip.conf` first to locate the drifted setting. Update the line so it enforces `real_ip_header X-Forwarded-For;` without deleting the rest of the file.
