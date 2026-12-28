Inspect `/etc/systemd/system/sock-form.socket` first to locate the drifted setting. Update the line so it enforces `ListenStream=9439` without deleting the rest of the file.
