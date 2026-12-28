Inspect `/etc/systemd/system/sock-cron.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9425` without deleting the rest of the file.
