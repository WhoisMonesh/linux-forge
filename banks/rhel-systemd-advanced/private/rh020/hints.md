Inspect `/etc/systemd/system/sock-chat.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9419` without deleting the rest of the file.
