Inspect `/etc/systemd/system/sock-core.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9423` without deleting the rest of the file.
