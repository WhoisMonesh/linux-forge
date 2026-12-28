Inspect `/etc/systemd/system/sock-meta.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9461` without deleting the rest of the file.
