Inspect `/etc/systemd/system/watch-boot.path` first to locate the drifted setting. Update the line so it enforces `PathChanged=/opt/watch/boot` without deleting the rest of the file.
