Inspect `/etc/cron.d/cache-warm` first to locate the drifted setting. Update the line so it enforces `*/30 * * * * root /usr/local/bin/cache-warm.sh` without deleting the rest of the file.
