Inspect `/etc/systemd/system/app-cron.slice` first to locate the drifted setting. Update the line so it enforces `Description=Slice cron` without deleting the rest of the file.
