Inspect `/etc/systemd/system/watch-cron.path` first to locate the drifted setting. Update the line so it enforces `PathChanged=/opt/watch/cron` without deleting the rest of the file.
