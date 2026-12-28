Inspect `/etc/systemd/system/sock-fin.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9436` without deleting the rest of the file.
