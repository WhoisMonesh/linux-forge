Inspect `/etc/systemd/system/sock-git.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9442` without deleting the rest of the file.
