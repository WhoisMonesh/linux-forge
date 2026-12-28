Inspect `/etc/systemd/system/sock-flow.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9438` without deleting the rest of the file.
