Inspect `/etc/systemd/system/sock-evt.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9432` without deleting the rest of the file.
