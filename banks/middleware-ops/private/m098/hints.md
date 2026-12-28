Inspect `/etc/cron.d/geoip-update` first to locate the drifted setting. Update the line so it enforces `45 3 * * * root /usr/local/bin/geoip-update.sh` without deleting the rest of the file.
