Inspect `/etc/systemd/system/sock-fw.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9440` without deleting the rest of the file.
