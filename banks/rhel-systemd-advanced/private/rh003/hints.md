Inspect `/etc/systemd/system/sock-alert.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9402` without deleting the rest of the file.
