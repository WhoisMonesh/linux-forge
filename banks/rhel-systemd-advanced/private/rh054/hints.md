Inspect `/etc/systemd/system/sock-inv.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9453` without deleting the rest of the file.
