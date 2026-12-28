Inspect `/etc/systemd/system/sock-cache.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9414` without deleting the rest of the file.
