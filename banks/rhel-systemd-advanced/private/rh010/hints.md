Inspect `/etc/systemd/system/sock-batch.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9409` without deleting the rest of the file.
