Inspect `/etc/systemd/system/sock-auth.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9406` without deleting the rest of the file.
