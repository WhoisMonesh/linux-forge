Inspect `/etc/systemd/system/sock-file.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9435` without deleting the rest of the file.
