Inspect `/etc/systemd/system/sock-flag.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9437` without deleting the rest of the file.
