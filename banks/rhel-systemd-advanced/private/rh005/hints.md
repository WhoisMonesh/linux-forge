Inspect `/etc/systemd/system/sock-app.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9404` without deleting the rest of the file.
