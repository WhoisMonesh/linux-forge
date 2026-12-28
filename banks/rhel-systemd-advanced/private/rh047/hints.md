Inspect `/etc/systemd/system/sock-ha.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9446` without deleting the rest of the file.
