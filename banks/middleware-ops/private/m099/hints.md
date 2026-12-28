Inspect `/etc/cron.d/staging-stop` first to locate the drifted setting. Update the line so it enforces `0 22 * * * root /usr/local/bin/staging-stop.sh` without deleting the rest of the file.
