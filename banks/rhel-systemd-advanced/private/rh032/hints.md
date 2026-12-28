Inspect `/etc/systemd/system/sock-etl.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9431` without deleting the rest of the file.
