Inspect `/etc/nginx/conf.d/proxybuf.conf` first to locate the drifted setting. Update the line so it enforces `proxy_buffer_size 128k;` without deleting the rest of the file.
