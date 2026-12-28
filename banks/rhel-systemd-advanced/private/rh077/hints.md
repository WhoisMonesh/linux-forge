Inspect `/etc/systemd/system/watch-cache.path` first to locate the drifted setting. Update the line so it enforces `PathChanged=/opt/watch/cache` without deleting the rest of the file.
