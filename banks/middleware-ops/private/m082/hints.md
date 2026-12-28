Inspect `/etc/cron.d/redis-bgsave` first to locate the drifted setting. Update the line so it enforces `0 2 * * * root /usr/local/bin/redis-bgsave.sh` without deleting the rest of the file.
