Inspect `/etc/systemd/system/sock-idx.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9450` without deleting the rest of the file.
