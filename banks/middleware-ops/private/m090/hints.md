Inspect `/etc/cron.d/metrics-flush` first to locate the drifted setting. Update the line so it enforces `0 * * * * root /usr/local/bin/metrics-flush.sh` without deleting the rest of the file.
