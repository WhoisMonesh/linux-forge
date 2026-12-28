Inspect `/etc/systemd/system/sock-map.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9459` without deleting the rest of the file.
