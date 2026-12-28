Inspect `/etc/systemd/system/sock-bak.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9408` without deleting the rest of the file.
