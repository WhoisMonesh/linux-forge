Inspect `/etc/systemd/system/sock-edge.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9430` without deleting the rest of the file.
