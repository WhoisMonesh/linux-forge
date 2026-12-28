Inspect `/etc/cron.d/cert-check` first to locate the drifted setting. Update the line so it enforces `0 4 * * * root /usr/local/bin/cert-check.sh` without deleting the rest of the file.
