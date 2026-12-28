Inspect `/etc/systemd/system/sock-gw.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9445` without deleting the rest of the file.
