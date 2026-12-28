Inspect `/etc/cron.d/api-probe` first to locate the drifted setting. Update the line so it enforces `*/5 * * * * root /usr/local/bin/api-probe.sh` without deleting the rest of the file.
