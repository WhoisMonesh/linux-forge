Inspect `/etc/cron.d/audit-export` first to locate the drifted setting. Update the line so it enforces `30 2 * * * root /usr/local/bin/audit-export.sh` without deleting the rest of the file.
