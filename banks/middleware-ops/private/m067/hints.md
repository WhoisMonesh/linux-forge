Inspect `/etc/nginx/conf.d/xframe.conf` first to locate the drifted setting. Update the line so it enforces `X-Frame-Options DENY` without deleting the rest of the file.
