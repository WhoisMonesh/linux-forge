Inspect `/etc/systemd/system/sock-geo.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9441` without deleting the rest of the file.
