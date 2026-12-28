Inspect `/etc/systemd/system/sock-boot.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9412` without deleting the rest of the file.
