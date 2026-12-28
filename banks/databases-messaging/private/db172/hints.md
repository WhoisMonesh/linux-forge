Inspect `/etc/rabbitmq/conf.d/downloads.conf` first to locate the drifted setting. Update the line so it enforces `listeners.tcp.default = 5672` without deleting the rest of the file.
