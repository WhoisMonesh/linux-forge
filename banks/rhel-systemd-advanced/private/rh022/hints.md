Inspect `/etc/systemd/system/sock-cli.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9421` without deleting the rest of the file.
