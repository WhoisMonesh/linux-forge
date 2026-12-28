Inspect `/etc/systemd/system/sock-kiosk.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9456` without deleting the rest of the file.
