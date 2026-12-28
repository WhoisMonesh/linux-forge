Inspect `/etc/cron.d/tmp-prune` first to locate the drifted setting. Update the line so it enforces `0 0 * * 0 root /usr/local/bin/tmp-prune.sh` without deleting the rest of the file.
