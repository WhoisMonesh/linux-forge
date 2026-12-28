Inspect `/etc/cron.d/apt-report` first to locate the drifted setting. Update the line so it enforces `0 3 * * 1 root /usr/local/bin/apt-report.sh` without deleting the rest of the file.
