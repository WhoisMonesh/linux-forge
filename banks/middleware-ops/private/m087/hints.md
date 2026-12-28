Inspect `/etc/cron.d/disk-watch` first to locate the drifted setting. Update the line so it enforces `*/10 * * * * root /usr/local/bin/disk-watch.sh` without deleting the rest of the file.
