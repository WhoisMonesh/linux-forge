Inspect `/etc/systemd/system/sock-data.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9426` without deleting the rest of the file.
