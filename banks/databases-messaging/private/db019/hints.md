Inspect `/etc/postgresql/16/main/conf.d/dashboard.conf` first to locate the drifted setting. Update the line so it enforces `max_connections = 200` without deleting the rest of the file.
