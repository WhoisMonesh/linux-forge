Inspect `/etc/systemd/system/sock-exp.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9433` without deleting the rest of the file.
