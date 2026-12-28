Inspect `/etc/systemd/system/sock-calc.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9415` without deleting the rest of the file.
