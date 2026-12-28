Inspect `/etc/cron.d/db-dump` first to locate the drifted setting. Update the line so it enforces `0 1 * * * root /usr/local/bin/db-dump.sh` without deleting the rest of the file.
