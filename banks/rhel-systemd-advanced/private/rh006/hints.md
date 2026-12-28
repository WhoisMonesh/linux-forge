Inspect `/etc/systemd/system/sock-arch.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9405` without deleting the rest of the file.
