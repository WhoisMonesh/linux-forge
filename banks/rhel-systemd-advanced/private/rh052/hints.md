Inspect `/etc/systemd/system/sock-img.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9451` without deleting the rest of the file.
