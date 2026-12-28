Inspect `/etc/nginx/conf.d/keepalive.conf` first to locate the drifted setting. Update the line so it enforces `keepalive_timeout 65;` without deleting the rest of the file.
