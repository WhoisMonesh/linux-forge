Inspect `/etc/systemd/system/sock-bus.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9413` without deleting the rest of the file.
