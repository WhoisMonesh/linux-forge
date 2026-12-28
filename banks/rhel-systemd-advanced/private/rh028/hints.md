Inspect `/etc/systemd/system/sock-db.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9427` without deleting the rest of the file.
