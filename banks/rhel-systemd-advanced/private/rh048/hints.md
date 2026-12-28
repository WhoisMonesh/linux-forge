Inspect `/etc/systemd/system/sock-hook.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9447` without deleting the rest of the file.
