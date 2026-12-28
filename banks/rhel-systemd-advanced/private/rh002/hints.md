Inspect `/etc/systemd/system/sock-adm.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9401` without deleting the rest of the file.
