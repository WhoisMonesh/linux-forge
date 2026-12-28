Inspect `/etc/systemd/system/sock-log.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9457` without deleting the rest of the file.
