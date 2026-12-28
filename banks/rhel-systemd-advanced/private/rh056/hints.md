Inspect `/etc/systemd/system/sock-key.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9455` without deleting the rest of the file.
