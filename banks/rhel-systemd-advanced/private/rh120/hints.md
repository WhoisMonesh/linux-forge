Inspect `/etc/systemd/system/watch-log.path` first to locate the drifted setting. Update the line so it enforces `PathChanged=/opt/watch/log` without deleting the rest of the file.
