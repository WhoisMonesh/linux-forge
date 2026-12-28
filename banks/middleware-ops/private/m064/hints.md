Inspect `/etc/nginx/conf.d/upload.conf` first to locate the drifted setting. Update the line so it enforces `client_max_body_size 50m;` without deleting the rest of the file.
