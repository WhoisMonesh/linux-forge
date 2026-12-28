Inspect `/etc/systemd/system/sock-blob.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9411` without deleting the rest of the file.
