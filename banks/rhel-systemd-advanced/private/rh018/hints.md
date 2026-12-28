Inspect `/etc/systemd/system/sock-cdn.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9417` without deleting the rest of the file.
