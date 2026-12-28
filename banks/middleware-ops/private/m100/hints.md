Inspect `/etc/cron.d/staging-start` first to locate the drifted setting. Update the line so it enforces `0 7 * * 1-5 root /usr/local/bin/staging-start.sh` without deleting the rest of the file.
