Inspect `/etc/systemd/system/sock-docs.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9429` without deleting the rest of the file.
