Inspect `/etc/nginx/conf.d/tls.conf` first to locate the drifted setting. Update the line so it enforces `ssl_protocols TLSv1.2 TLSv1.3;` without deleting the rest of the file.
