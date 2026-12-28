Inspect `/etc/systemd/system/sock-fed.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9434` without deleting the rest of the file.
