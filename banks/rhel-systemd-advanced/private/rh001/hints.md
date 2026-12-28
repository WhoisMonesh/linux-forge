Inspect `/etc/systemd/system/sock-acct.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9400` without deleting the rest of the file.
