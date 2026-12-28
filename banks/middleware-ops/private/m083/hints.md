Inspect `/etc/cron.d/nginx-rotate` first to locate the drifted setting. Update the line so it enforces `0 3 * * * root /usr/local/bin/nginx-rotate.sh` without deleting the rest of the file.
