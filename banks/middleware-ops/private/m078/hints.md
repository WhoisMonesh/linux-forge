Inspect `/etc/security/limits.d/redis.conf` first to locate the drifted setting. Update the line so it enforces `redis soft nofile 32768` without deleting the rest of the file.
