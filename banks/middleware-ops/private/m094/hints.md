Inspect `/etc/cron.d/archive-logs` first to locate the drifted setting. Update the line so it enforces `0 4 1 * * root /usr/local/bin/archive-logs.sh` without deleting the rest of the file.
