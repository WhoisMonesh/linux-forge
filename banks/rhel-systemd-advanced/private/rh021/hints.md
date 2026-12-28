Inspect `/etc/systemd/system/sock-ci.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9420` without deleting the rest of the file.
