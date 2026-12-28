Inspect `/etc/systemd/system/sock-cert.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9418` without deleting the rest of the file.
