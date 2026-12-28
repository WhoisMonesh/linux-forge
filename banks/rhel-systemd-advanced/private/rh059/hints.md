Inspect `/etc/systemd/system/sock-mail.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9458` without deleting the rest of the file.
