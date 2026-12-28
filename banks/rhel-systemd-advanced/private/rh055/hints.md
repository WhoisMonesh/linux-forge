Inspect `/etc/systemd/system/sock-job.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9454` without deleting the rest of the file.
