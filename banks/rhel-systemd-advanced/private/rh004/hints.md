Inspect `/etc/systemd/system/sock-api.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9403` without deleting the rest of the file.
