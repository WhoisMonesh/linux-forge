Inspect `/etc/systemd/system/sock-bill.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9410` without deleting the rest of the file.
