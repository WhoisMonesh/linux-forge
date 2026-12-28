Inspect `/etc/systemd/system/sock-iam.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9449` without deleting the rest of the file.
