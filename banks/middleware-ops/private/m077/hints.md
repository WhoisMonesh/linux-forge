Inspect `/etc/security/limits.d/pg.conf` first to locate the drifted setting. Update the line so it enforces `postgres soft nofile 65536` without deleting the rest of the file.
