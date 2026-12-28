Inspect `/etc/rabbitmq/conf.d/analytics.conf` first to locate the drifted setting. Update the line so it enforces `listeners.tcp.default = 5672` without deleting the rest of the file.
