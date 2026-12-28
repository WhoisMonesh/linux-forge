Inspect `/etc/systemd/system/sock-auto.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9407` without deleting the rest of the file.
