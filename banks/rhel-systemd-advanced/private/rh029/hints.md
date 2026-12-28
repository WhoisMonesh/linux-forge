Inspect `/etc/systemd/system/sock-dns.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9428` without deleting the rest of the file.
