Inspect `/etc/cron.d/sec-scan` first to locate the drifted setting. Update the line so it enforces `0 2 * * 0 root /usr/local/bin/sec-scan.sh` without deleting the rest of the file.
