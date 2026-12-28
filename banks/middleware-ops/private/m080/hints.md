Inspect `/etc/systemd/journald.conf.d/retention.conf` first to locate the drifted setting. Update the line so it enforces `MaxRetentionSec=14day` without deleting the rest of the file.
