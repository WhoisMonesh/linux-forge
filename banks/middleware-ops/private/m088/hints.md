Inspect `/etc/cron.d/queue-depth` first to locate the drifted setting. Update the line so it enforces `*/15 * * * * root /usr/local/bin/queue-depth.sh` without deleting the rest of the file.
