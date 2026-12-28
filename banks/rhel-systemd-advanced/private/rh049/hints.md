Inspect `/etc/systemd/system/sock-hr.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9448` without deleting the rest of the file.
