Inspect `/etc/systemd/journald.conf.d/size.conf` first to locate the drifted setting. Update the line so it enforces `SystemMaxUse=500M` without deleting the rest of the file.
