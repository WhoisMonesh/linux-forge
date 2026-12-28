Inspect `/etc/systemd/system/sock-crm.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9424` without deleting the rest of the file.
