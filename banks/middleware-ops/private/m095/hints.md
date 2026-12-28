Inspect `/etc/cron.d/standup-digest` first to locate the drifted setting. Update the line so it enforces `0 6 * * 1-5 root /usr/local/bin/standup-digest.sh` without deleting the rest of the file.
